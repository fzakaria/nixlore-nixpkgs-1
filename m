From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: goModules using go workspaces with Go >= 1.22
Date: Thu, 28 Mar 2024 04:30:40 +0000
Message-ID: <299096.c2024374659@nixpkgs.nixlore.dev>
In-Reply-To: <299096@nixpkgs.nixlore.dev>
References: <299096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299096#issuecomment-2024374659
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> passing GOWORK=off to the goModules derivation

Very strongly suggest doing this.

> The size difference is interesting, I'd expect it to be smaller with proxyVendor. From my experience, using proxyVendor is faster in most cases (but I never checked size).

I'd expect that `proxyVendor` would be both bigger and slower. The `proxyVendor` method used to be the default when `buildGoModule` was first added, then we switched to `-mod=vendor` and later `proxyVendor` was readded to handle edge cases.

___

I think this could work but not sure offhand if it might break something as the current assumption is that env isn't passed through to the vendor derivation.
```diff
diff --git a/pkgs/applications/networking/cluster/talosctl/default.nix b/pkgs/applications/networking/cluster/talosctl/default.nix
index ae3d300a9eb8..a8c326b288e2 100644
--- a/pkgs/applications/networking/cluster/talosctl/default.nix
+++ b/pkgs/applications/networking/cluster/talosctl/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" ];
 
-  GOWORK = "off";
+  env.GOWORK = "off";
 
   subPackages = [ "cmd/talosctl" ];
 
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 153b675d48ae..2aa589f6082b 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -78,6 +78,7 @@ let
     preBuild = args.preBuild or "";
     postBuild = args.modPostBuild or "";
     sourceRoot = args.sourceRoot or "";
+    env = args.env or null;
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
       "GIT_PROXY_COMMAND"

```
