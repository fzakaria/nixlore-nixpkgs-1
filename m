From: "Hubert Jasudowicz" <hubert.jasudowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGo{Module,Package}: Support PIE mode on Linux
Date: Tue, 24 Sep 2024 23:20:25 +0000
Message-ID: <344325.patch.5b41d6257f5c@nixpkgs.nixlore.dev>
In-Reply-To: <344325@nixpkgs.nixlore.dev>
References: <344325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344325/commits/5b41d6257f5c7ba44bbf7b1c0b858181449e4f13
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to support PIE builds on Linux CGO_ENABLED must be set
and -linkmode=external added to ldflags, otherwise generated binaries
are broken and depend on interpreter paths such as
/lib64/ld-linux-x86-64.so.2.
---
 pkgs/build-support/go/module.nix  | 13 +++++++++++--
 pkgs/build-support/go/package.nix | 15 ++++++++++++---
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index e1e39918436b..4e21c2351c0e 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -63,6 +63,11 @@ let
   GO111MODULE = "on";
   GOTOOLCHAIN = "local";
 
+  # When building PIE binaries for Linux, we must set CGO_ENABLED and enable external linking.
+  # Otherwise the emitted binary still depends on ld.so but at wrong path
+  linuxGnuPie = builtins.elem "pie" stdenv.cc.bintools.defaultHardeningFlags
+    && stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu;
+
 in
 (stdenv.mkDerivation (finalAttrs:
   args
@@ -175,10 +180,14 @@ in
         (lib.optional (!finalAttrs.proxyVendor) "-mod=vendor")
       ++ lib.warnIf (builtins.elem "-trimpath" GOFLAGS) "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
         (lib.optional (!allowGoReference) "-trimpath");
-    inherit CGO_ENABLED enableParallelBuilding GO111MODULE GOTOOLCHAIN;
+    inherit enableParallelBuilding GO111MODULE GOTOOLCHAIN;
+
+    CGO_ENABLED = linuxGnuPie || CGO_ENABLED;
 
     # If not set to an explicit value, set the buildid empty for reproducibility.
-    ldflags = ldflags ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid=";
+    ldflags = ldflags
+    ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid="
+    ++ lib.optional linuxGnuPie "-linkmode=external";
 
     configurePhase = args.configurePhase or (''
       runHook preConfigure
diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix
index 754736dfbe6e..a46ceb8fb7e0 100644
--- a/pkgs/build-support/go/package.nix
+++ b/pkgs/build-support/go/package.nix
@@ -75,6 +75,12 @@ let
 
   goPath = if goDeps != null then importGodeps { depsFile = goDeps; } ++ extraSrcs
                              else extraSrcs;
+
+  # When building PIE binaries for Linux, we must set CGO_ENABLED and enable external linking.
+  # Otherwise the emitted binary still depends on ld.so but at wrong path
+  linuxGnuPie = builtins.elem "pie" stdenv.cc.bintools.defaultHardeningFlags
+    && stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu;
+
   package = stdenv.mkDerivation (
     (builtins.removeAttrs args [ "goPackageAliases" "disabled" "extraSrcs"]) // {
 
@@ -87,7 +93,9 @@ let
     GOHOSTARCH = go.GOHOSTARCH or null;
     GOHOSTOS = go.GOHOSTOS or null;
 
-    inherit CGO_ENABLED enableParallelBuilding;
+    inherit enableParallelBuilding;
+
+    CGO_ENABLED = linuxGnuPie || CGO_ENABLED;
 
     GO111MODULE = "off";
     GOTOOLCHAIN = "local";
@@ -95,8 +103,9 @@ let
 
     GOARM = toString (lib.intersectLists [(stdenv.hostPlatform.parsed.cpu.version or "")] ["5" "6" "7"]);
 
-    # If not set to an explicit value, set the buildid empty for reproducibility.
-    ldflags = ldflags ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid=";
+    ldflags = ldflags
+    ++ lib.optional (!lib.any (lib.hasPrefix "-buildid=") ldflags) "-buildid="
+    ++ lib.optional linuxGnuPie "-linkmode=external";
 
     configurePhase = args.configurePhase or (''
       runHook preConfigure
