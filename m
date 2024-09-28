From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] traefik: 3.0.4 -> 3.1.2, fix CVE-2024-45410
Date: Sat, 28 Sep 2024 11:32:23 +0000
Message-ID: <344222.c2380609960@nixpkgs.nixlore.dev>
In-Reply-To: <344222@nixpkgs.nixlore.dev>
References: <344222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344222#issuecomment-2380609960
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to compare my patch:
```console
$ git clone https://github.com/traefik/traefik.git
$ cd traefik

 # Backport upstream v2 -> v3 merge that contains fix
 # See https://github.com/traefik/traefik/commit/093989fc14f40fb54c0fe1221b363427f6129be7
$ git switch -c traefik-3.1.2-backport-merge v3.1.2
 # --strategy-option=ours resolves a conflict in GH Actions manifests
$ git cherry-pick --strategy-option=ours -m1 093989fc14f40fb54c0fe1221b363427f6129be7

 # Apply my patch from this PR
$ git switch -c traefik-3.1.2-backport-Scrumplex v3.1.2
$ curl -L "https://github.com/Scrumplex/nixpkgs/raw/3002cd2380d272a295efa174b3148cb5b7d632e2/pkgs/servers/traefik/fix-CVE-2024-45410.patch" | git am

 # Diff my patch against branch we prepared before
$ git diff traefik-3.1.2-backport-merge -- \
    docs/content/reference/static-configuration/cli-ref.md \
    docs/content/reference/static-configuration/env-ref.md \
    docs/content/reference/static-configuration/file.toml \
    docs/content/reference/static-configuration/file.yaml \
    docs/content/routing/entrypoints.md \
    integration/fixtures/headers/connection_hop_by_hop_headers.toml \
    integration/headers_test.go \
    pkg/config/static/entrypoints.go \
    pkg/middlewares/auth/connectionheader.go \
    pkg/middlewares/auth/connectionheader_test.go \
    pkg/middlewares/auth/forward.go \
    pkg/middlewares/forwardedheaders/forwarded_header.go \
    pkg/middlewares/forwardedheaders/forwarded_header_test.go \
    pkg/middlewares/headers/headers.go \
    pkg/server/server_entrypoint_tcp.go
```
Output of this diff
```diff
diff --git a/docs/content/reference/static-configuration/cli-ref.md b/docs/content/reference/static-configuration/cli-ref.md
index 31cba972a..3a1489b95 100644
--- a/docs/content/reference/static-configuration/cli-ref.md
+++ b/docs/content/reference/static-configuration/cli-ref.md
@@ -117,9 +117,6 @@ Entry points definition. (Default: ```false```)
 `--entrypoints.<name>.address`:  
 Entry point address.
 
-`--entrypoints.<name>.allowacmebypass`:  
-Enables handling of ACME TLS and HTTP challenges with custom routers. (Default: ```false```)
-
 `--entrypoints.<name>.asdefault`:  
 Adds this EntryPoint to the list of default EntryPoints to be used on routers that don't have any Entrypoint defined. (Default: ```false```)
 
diff --git a/docs/content/reference/static-configuration/env-ref.md b/docs/content/reference/static-configuration/env-ref.md
index 4482c12c6..38c71b75d 100644
--- a/docs/content/reference/static-configuration/env-ref.md
+++ b/docs/content/reference/static-configuration/env-ref.md
@@ -117,9 +117,6 @@ Entry points definition. (Default: ```false```)
 `TRAEFIK_ENTRYPOINTS_<NAME>_ADDRESS`:  
 Entry point address.
 
-`TRAEFIK_ENTRYPOINTS_<NAME>_ALLOWACMEBYPASS`:  
-Enables handling of ACME TLS and HTTP challenges with custom routers. (Default: ```false```)
-
 `TRAEFIK_ENTRYPOINTS_<NAME>_ASDEFAULT`:  
 Adds this EntryPoint to the list of default EntryPoints to be used on routers that don't have any Entrypoint defined. (Default: ```false```)
 
diff --git a/docs/content/reference/static-configuration/file.toml b/docs/content/reference/static-configuration/file.toml
index ee8b9a01b..ccd013069 100644
--- a/docs/content/reference/static-configuration/file.toml
+++ b/docs/content/reference/static-configuration/file.toml
@@ -30,7 +30,6 @@
 [entryPoints]
   [entryPoints.EntryPoint0]
     address = "foobar"
-    allowACMEByPass = true
     reusePort = true
     asDefault = true
     [entryPoints.EntryPoint0.transport]
diff --git a/docs/content/reference/static-configuration/file.yaml b/docs/content/reference/static-configuration/file.yaml
index 9d5df1cc6..de8ac21c8 100644
--- a/docs/content/reference/static-configuration/file.yaml
+++ b/docs/content/reference/static-configuration/file.yaml
@@ -35,7 +35,6 @@ tcpServersTransport:
 entryPoints:
   EntryPoint0:
     address: foobar
-    allowACMEByPass: true
     reusePort: true
     asDefault: true
     transport:
diff --git a/docs/content/routing/entrypoints.md b/docs/content/routing/entrypoints.md
index f01d06785..53a707783 100644
--- a/docs/content/routing/entrypoints.md
+++ b/docs/content/routing/entrypoints.md
@@ -233,35 +233,6 @@ If both TCP and UDP are wanted for the same port, two entryPoints definitions ar
 
     Full details for how to specify `address` can be found in [net.Listen](https://golang.org/pkg/net/#Listen) (and [net.Dial](https://golang.org/pkg/net/#Dial)) of the doc for go.
 
-### AllowACMEByPass
-
-_Optional, Default=false_
-
-`allowACMEByPass` determines whether a user defined router can handle ACME TLS or HTTP challenges instead of the Traefik dedicated one.
-This option can be used when a Traefik instance has one or more certificate resolvers configured,
-but is also used to route challenges connections/requests to services that could also initiate their own ACME challenges.
-
-??? info "No Certificate Resolvers configured"
-
-    It is not necessary to use the `allowACMEByPass' option certificate option if no certificate resolver is defined.
-    In fact, Traefik will automatically allow ACME TLS or HTTP requests to be handled by custom routers in this case, since there can be no concurrency with its own challenge handlers.
-
-```yaml tab="File (YAML)"
-entryPoints:
-  foo:
-    allowACMEByPass: true
-```
-
-```toml tab="File (TOML)"
-[entryPoints.foo]
-  [entryPoints.foo.allowACMEByPass]
-    allowACMEByPass = true
-```
-
-```bash tab="CLI"
---entryPoints.name.allowACMEByPass=true
-```
-
 ### ReusePort
 
 _Optional, Default=false_
diff --git a/pkg/config/static/entrypoints.go b/pkg/config/static/entrypoints.go
index 79a0acf5b..f9256f9fc 100644
--- a/pkg/config/static/entrypoints.go
+++ b/pkg/config/static/entrypoints.go
@@ -12,7 +12,6 @@ import (
 // EntryPoint holds the entry point configuration.
 type EntryPoint struct {
 	Address          string                `description:"Entry point address." json:"address,omitempty" toml:"address,omitempty" yaml:"address,omitempty"`
-	AllowACMEByPass  bool                  `description:"Enables handling of ACME TLS and HTTP challenges with custom routers." json:"allowACMEByPass,omitempty" toml:"allowACMEByPass,omitempty" yaml:"allowACMEByPass,omitempty"`
 	ReusePort        bool                  `description:"Enables EntryPoints from the same or different processes listening on the same TCP/UDP port." json:"reusePort,omitempty" toml:"reusePort,omitempty" yaml:"reusePort,omitempty"`
 	AsDefault        bool                  `description:"Adds this EntryPoint to the list of default EntryPoints to be used on routers that don't have any Entrypoint defined." json:"asDefault,omitempty" toml:"asDefault,omitempty" yaml:"asDefault,omitempty"`
 	Transport        *EntryPointsTransport `description:"Configures communication between clients and Traefik." json:"transport,omitempty" toml:"transport,omitempty" yaml:"transport,omitempty" export:"true"`
diff --git a/pkg/server/server_entrypoint_tcp.go b/pkg/server/server_entrypoint_tcp.go
index 34285d0b1..07350885a 100644
--- a/pkg/server/server_entrypoint_tcp.go
+++ b/pkg/server/server_entrypoint_tcp.go
@@ -185,10 +185,7 @@ func NewTCPEntryPoint(ctx context.Context, name string, config *static.EntryPoin
 		return nil, fmt.Errorf("error preparing server: %w", err)
 	}
 
-	rt, err := tcprouter.NewRouter()
-	if err != nil {
-		return nil, fmt.Errorf("error preparing tcp router: %w", err)
-	}
+	rt := &tcprouter.Router{}
 
 	reqDecorator := requestdecorator.New(hostResolverConfig)
 
```
</details

This should show you the diff of all files affected by my patch as well as upstream's v2 patch.

in my case I can only see some changes related to acme and a change that isn't present in the original patch in `pkg/server/server_entrypoint_tcp.go`
