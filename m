From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: accept fixed-point function argument
Date: Sat, 22 Jun 2024 15:57:33 +0000
Message-ID: <321791.patch.6cde13eb602e@nixpkgs.nixlore.dev>
In-Reply-To: <321791@nixpkgs.nixlore.dev>
References: <321791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321791/commits/6cde13eb602e4232ed3662fe0679478e581c1931
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/go.section.md |  6 +--
 pkgs/build-support/go/module.nix       | 59 ++++++++++++++------------
 2 files changed, 35 insertions(+), 30 deletions(-)

diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
index d98ecb1c0421..fc7142b633fe 100644
--- a/doc/languages-frameworks/go.section.md
+++ b/doc/languages-frameworks/go.section.md
@@ -39,14 +39,14 @@ The following is an example expression using `buildGoModule`:
 
 ```nix
 {
-  pet = buildGoModule rec {
+  pet = buildGoModule (finalAttrs: {
     pname = "pet";
     version = "0.3.4";
 
     src = fetchFromGitHub {
       owner = "knqyf263";
       repo = "pet";
-      rev = "v${version}";
+      rev = "v${finalAttrs.version}";
       hash = "sha256-Gjw1dRrgM8D3G7v6WIM2+50r4HmTXvx0Xxme2fH9TlQ=";
     };
 
@@ -58,7 +58,7 @@ The following is an example expression using `buildGoModule`:
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ kalbasit ];
     };
-  };
+  });
 }
 ```
 
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index bc28fbf6fc42..a306c40054e2 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -1,6 +1,7 @@
 { go, cacert, git, lib, stdenv }:
 
-{ name ? "${args'.pname}-${args'.version}"
+let postArgsFunc =
+{ name ? "${prevAttrs.pname}-${prevAttrs.version}"
 , src
 , nativeBuildInputs ? [ ]
 , passthru ? { }
@@ -17,7 +18,7 @@
   # if vendorHash is null, then we won't fetch any dependencies and
   # rely on the vendor folder within the source.
 , vendorHash ? throw (
-    if args'?vendorSha256 then
+    if prevAttrs?vendorSha256 then
       "buildGoModule: Expect vendorHash instead of vendorSha256"
     else
       "buildGoModule: vendorHash is missing"
@@ -53,13 +54,11 @@
 , buildFlagsArray ? ""
 
 , ...
-}@args':
+}@prevAttrs:
 
 assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";
 
 let
-  args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" "vendorHash" ];
-
   GO111MODULE = "on";
   GOTOOLCHAIN = "local";
 
@@ -67,9 +66,9 @@ let
   (stdenv.mkDerivation {
     name = "${name}-go-modules";
 
-    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ go git cacert ];
+    nativeBuildInputs = (prevAttrs.nativeBuildInputs or [ ]) ++ [ go git cacert ];
 
-    inherit (args) src;
+    inherit (prevAttrs) src;
     inherit (go) GOOS GOARCH;
     inherit GO111MODULE GOTOOLCHAIN;
 
@@ -77,14 +76,14 @@ let
     # argue it's not ideal. Changing it may break vendor hashes in Nixpkgs and
     # out in the wild. In anycase, it's documented in:
     # doc/languages-frameworks/go.section.md
-    prePatch = args.prePatch or "";
-    patches = args.patches or [ ];
-    patchFlags = args.patchFlags or [ ];
-    postPatch = args.postPatch or "";
-    preBuild = args.preBuild or "";
-    postBuild = args.modPostBuild or "";
-    sourceRoot = args.sourceRoot or "";
-    env = args.env or { };
+    prePatch = prevAttrs.prePatch or "";
+    patches = prevAttrs.patches or [ ];
+    patchFlags = prevAttrs.patchFlags or [ ];
+    postPatch = prevAttrs.postPatch or "";
+    preBuild = prevAttrs.preBuild or "";
+    postBuild = prevAttrs.modPostBuild or "";
+    sourceRoot = prevAttrs.sourceRoot or "";
+    env = prevAttrs.env or { };
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
       "GIT_PROXY_COMMAND"
@@ -92,7 +91,7 @@ let
       "GOPROXY"
     ];
 
-    configurePhase = args.modConfigurePhase or ''
+    configurePhase = prevAttrs.modConfigurePhase or ''
       runHook preConfigure
       export GOCACHE=$TMPDIR/go-cache
       export GOPATH="$TMPDIR/go"
@@ -100,7 +99,7 @@ let
       runHook postConfigure
     '';
 
-    buildPhase = args.modBuildPhase or (''
+    buildPhase = prevAttrs.modBuildPhase or (''
       runHook preBuild
     '' + lib.optionalString deleteVendor ''
       if [ ! -d vendor ]; then
@@ -130,7 +129,7 @@ let
       runHook postBuild
     '');
 
-    installPhase = args.modInstallPhase or ''
+    installPhase = prevAttrs.modInstallPhase or ''
       runHook preInstall
 
       ${if proxyVendor then ''
@@ -156,8 +155,12 @@ let
     # error: empty hash requires explicit hash algorithm
     outputHashAlgo = if vendorHash == "" then "sha256" else null;
   }).overrideAttrs overrideModAttrs;
-
-  package = stdenv.mkDerivation (args // {
+in
+  (builtins.removeAttrs prevAttrs [
+    "overrideModAttrs"
+    "vendorSha256"
+    "vendorHash"
+  ]) // {
     nativeBuildInputs = [ go ] ++ nativeBuildInputs;
 
     inherit (go) GOOS GOARCH;
@@ -172,7 +175,7 @@ let
     # If not set to an explicit value, set the buildid empty for reproducibility.
     ldflags = ldflags ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid=";
 
-    configurePhase = args.configurePhase or (''
+    configurePhase = prevAttrs.configurePhase or (''
       runHook preConfigure
 
       export GOCACHE=$TMPDIR/go-cache
@@ -198,7 +201,7 @@ let
       runHook postConfigure
     '');
 
-    buildPhase = args.buildPhase or (
+    buildPhase = prevAttrs.buildPhase or (
       lib.warnIf (buildFlags != "" || buildFlagsArray != "")
         "`buildFlags`/`buildFlagsArray` are deprecated and will be removed in the 24.11 release. Use the `ldflags` and/or `tags` attributes instead of `buildFlags`/`buildFlagsArray`"
       lib.warnIf (builtins.elem "-buildid=" ldflags)
@@ -285,8 +288,8 @@ let
       runHook postBuild
     '');
 
-    doCheck = args.doCheck or true;
-    checkPhase = args.checkPhase or ''
+    doCheck = prevAttrs.doCheck or true;
+    checkPhase = prevAttrs.checkPhase or ''
       runHook preCheck
       # We do not set trimpath for tests, in case they reference test assets
       export GOFLAGS=''${GOFLAGS//-trimpath/}
@@ -298,7 +301,7 @@ let
       runHook postCheck
     '';
 
-    installPhase = args.installPhase or ''
+    installPhase = prevAttrs.installPhase or ''
       runHook preInstall
 
       mkdir -p $out
@@ -318,6 +321,8 @@ let
       # Add default meta information
       platforms = go.meta.platforms or lib.platforms.all;
     } // meta;
-  });
+  };
 in
-package
+args: stdenv.mkDerivation (finalAttrs:
+  postArgsFunc (if builtins.isAttrs args then args else args finalAttrs)
+)
