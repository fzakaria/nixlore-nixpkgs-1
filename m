From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildGoModule: introduce goFlags to form GOFLAGS
Date: Thu, 28 Nov 2024 06:40:23 +0000
Message-ID: <359744.patch.8bd0d067dc6d@nixpkgs.nixlore.dev>
In-Reply-To: <359744@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744/commits/8bd0d067dc6d3f432b65038c67587a5f75404d69
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/go.section.md        |  4 +++
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 pkgs/build-support/go/module.nix              | 27 ++++++++++++++-----
 3 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index 4529639f3d4a..7a28841a4472 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -117,6 +117,10 @@ The root directory of the Go module that contains the `go.mod` file.
 
 Defaults to `./`, which is the root of `src`.
 
+### `goFlags` {#var-go-goFlags}
+
+A string list of flags to form the environment variable `GOFLAGS` at the beginning of `buildPhase` and `checkPhase`, overridable via `overrideAttrs`.
+
 ### `ldflags` {#var-go-ldflags}
 
 A string list of flags to pass to the Go linker tool via the `-ldflags` argument of `go build`. Possible values can be retrieved by running `go tool link --help`.
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 6814caa1bad2..a1f1006228cb 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -40,6 +40,8 @@
 - `binwalk` was updated to 3.1.0, which has been rewritten in rust. The python module is no longer available.
   See the release notes of [3.1.0](https://github.com/ReFirmLabs/binwalk/releases/tag/v3.1.0) for more information.
 
+- `buildGoModule` receives a new argument `goFlags` to form the environment variable `GOFLAGS` during build. `GOFLAGS` specified as a `buildGoModule` argument is assimilated into `goFlags` during evaluation for compatibility purposes, but such way of specification is deprecated and the compatibility behaviour would be removed in future releases.
+
 - `buildGoPackage` has been removed. Use `buildGoModule` instead. See the [Go section in the nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-language-go) for details.
 
 - `timescaledb` requires manual upgrade steps.
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 4ef0bcc9db21..a32d6e40cf34 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -167,12 +167,24 @@ in
 
     inherit (go) GOOS GOARCH;
 
-    GOFLAGS = GOFLAGS
-      ++ lib.warnIf (lib.any (lib.hasPrefix "-mod=") GOFLAGS) "use `proxyVendor` to control Go module/vendor behavior instead of setting `-mod=` in GOFLAGS"
+    inherit CGO_ENABLED enableParallelBuilding GO111MODULE GOTOOLCHAIN;
+
+    goFlags =
+      let
+        # Compatibility layers for direct specification of the GOFLAGS environment variable
+        goFlags =
+          lib.optionals (args?GOFLAGS) (
+            if lib.isString args.GOFLAGS then
+              lib.splitString args.GOFLAGS
+            else args.GOFLAGS
+          ) ++ args.goFlags or [ ];
+      in
+      goFlags
+      ++ lib.warnIf (lib.any (lib.hasPrefix "-mod=") goFlags) "use `proxyVendor` to control Go module/vendor behavior instead of setting `-mod=` in goFlags"
         (lib.optional (!finalAttrs.proxyVendor) "-mod=vendor")
-      ++ lib.warnIf (builtins.elem "-trimpath" GOFLAGS) "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
+      ++ lib.warnIf (builtins.elem "-trimpath" goFlags) "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
         (lib.optional (!allowGoReference) "-trimpath");
-    inherit CGO_ENABLED enableParallelBuilding GO111MODULE GOTOOLCHAIN;
+
 
     # If not set to an explicit value, set the buildid empty for reproducibility.
     ldflags = ldflags ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid=";
@@ -197,7 +209,7 @@ in
       # currently pie is only enabled by default in pkgsMusl
       # this will respect the `hardening{Disable,Enable}` flags if set
       if [[ $NIX_HARDENING_ENABLE =~ "pie" ]]; then
-        export GOFLAGS="-buildmode=pie $GOFLAGS"
+        prependToVar goFlags -buildmode=pie
       fi
 
       runHook postConfigure
@@ -209,6 +221,8 @@ in
     ''
       runHook preBuild
 
+      export GOFLAGS="''${goFlags[*]}"
+
       exclude='\(/_\|examples\|Godeps\|testdata'
       if [[ -n "$excludedPackages" ]]; then
         IFS=' ' read -r -a excludedArr <<<$excludedPackages
@@ -283,7 +297,8 @@ in
     checkPhase = args.checkPhase or ''
       runHook preCheck
       # We do not set trimpath for tests, in case they reference test assets
-      export GOFLAGS=''${GOFLAGS//-trimpath/}
+      removeAllPrefixedFromVar goFlags -trimpath
+      export GOFLAGS="''${goFlags[*]}"
 
       for pkg in $(getGoDirs test); do
         buildGoDir test "$pkg"
