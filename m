From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go: clean up GOOS/GOARCH/etc
Date: Mon, 03 Mar 2025 06:49:23 +0000
Message-ID: <386611.patch.8824fb7d3774@nixpkgs.nixlore.dev>
In-Reply-To: <386611@nixpkgs.nixlore.dev>
References: <386611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386611/commits/8824fb7d3774f5e094c8c40778dcc117fbfdebb6
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a minor clean up that changes the existing implementation to use
{build,host,target}Platform’s go attribute without mass rebuilds.
---
 pkgs/development/compilers/go/1.22.nix   | 36 ++++--------------------
 pkgs/development/compilers/go/1.23.nix   | 36 ++++--------------------
 pkgs/development/compilers/go/1.24.nix   | 36 ++++--------------------
 pkgs/development/compilers/go/binary.nix | 34 +++++++++-------------
 4 files changed, 32 insertions(+), 110 deletions(-)

diff --git a/pkgs/development/compilers/go/1.22.nix b/pkgs/development/compilers/go/1.22.nix
index b64be8d90a71..31445f87d8c5 100644
--- a/pkgs/development/compilers/go/1.22.nix
+++ b/pkgs/development/compilers/go/1.22.nix
@@ -20,27 +20,6 @@ let
 
   skopeoTest = skopeo.override { buildGoModule = buildGo122Module; };
 
-  goarch =
-    platform:
-    {
-      "aarch64" = "arm64";
-      "arm" = "arm";
-      "armv5tel" = "arm";
-      "armv6l" = "arm";
-      "armv7l" = "arm";
-      "i686" = "386";
-      "mips" = "mips";
-      "mips64el" = "mips64le";
-      "mipsel" = "mipsle";
-      "powerpc64" = "ppc64";
-      "powerpc64le" = "ppc64le";
-      "riscv64" = "riscv64";
-      "s390x" = "s390x";
-      "x86_64" = "amd64";
-      "wasm32" = "wasm";
-    }
-    .${platform.parsed.cpu.name} or (throw "Unsupported system: ${platform.parsed.cpu.name}");
-
   # We need a target compiler which is still runnable at build time,
   # to handle the cross-building case where build != host == target
   targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
@@ -95,25 +74,22 @@ stdenv.mkDerivation (finalAttrs: {
     ./go_no_vendor_checks-1.22.patch
   ];
 
-  GOOS = if stdenv.targetPlatform.isWasi then "wasip1" else stdenv.targetPlatform.parsed.kernel.name;
-  GOARCH = goarch stdenv.targetPlatform;
+  GOOS = stdenv.targetPlatform.go.env.GOOS;
+  GOARCH = stdenv.targetPlatform.go.env.GOARCH;
   # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
   # Go will nevertheless build a for host system that we will copy over in
   # the install phase.
-  GOHOSTOS = stdenv.buildPlatform.parsed.kernel.name;
-  GOHOSTARCH = goarch stdenv.buildPlatform;
+  GOHOSTOS = stdenv.buildPlatform.go.env.GOOS;
+  GOHOSTARCH = stdenv.buildPlatform.go.env.GOARCH;
 
   # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
   # to be different from CC/CXX
   CC_FOR_TARGET = if isCross then "${targetCC}/bin/${targetCC.targetPrefix}cc" else null;
   CXX_FOR_TARGET = if isCross then "${targetCC}/bin/${targetCC.targetPrefix}c++" else null;
 
-  GOARM = toString (
-    lib.intersectLists [ (stdenv.hostPlatform.parsed.cpu.version or "") ] [ "5" "6" "7" ]
-  );
+  GOARM = stdenv.hostPlatform.go.env.GOARM or "";
   GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
-  # Wasi does not support CGO
-  CGO_ENABLED = if stdenv.targetPlatform.isWasi then 0 else 1;
+  CGO_ENABLED = if stdenv.targetPlatform.go.cgoSupported then 1 else 0;
 
   GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
 
diff --git a/pkgs/development/compilers/go/1.23.nix b/pkgs/development/compilers/go/1.23.nix
index 76a3e8548681..a525f68daa55 100644
--- a/pkgs/development/compilers/go/1.23.nix
+++ b/pkgs/development/compilers/go/1.23.nix
@@ -20,27 +20,6 @@ let
 
   skopeoTest = skopeo.override { buildGoModule = buildGo123Module; };
 
-  goarch =
-    platform:
-    {
-      "aarch64" = "arm64";
-      "arm" = "arm";
-      "armv5tel" = "arm";
-      "armv6l" = "arm";
-      "armv7l" = "arm";
-      "i686" = "386";
-      "mips" = "mips";
-      "mips64el" = "mips64le";
-      "mipsel" = "mipsle";
-      "powerpc64" = "ppc64";
-      "powerpc64le" = "ppc64le";
-      "riscv64" = "riscv64";
-      "s390x" = "s390x";
-      "x86_64" = "amd64";
-      "wasm32" = "wasm";
-    }
-    .${platform.parsed.cpu.name} or (throw "Unsupported system: ${platform.parsed.cpu.name}");
-
   # We need a target compiler which is still runnable at build time,
   # to handle the cross-building case where build != host == target
   targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
@@ -95,25 +74,22 @@ stdenv.mkDerivation (finalAttrs: {
     ./go_no_vendor_checks-1.23.patch
   ];
 
-  GOOS = if stdenv.targetPlatform.isWasi then "wasip1" else stdenv.targetPlatform.parsed.kernel.name;
-  GOARCH = goarch stdenv.targetPlatform;
+  GOOS = stdenv.targetPlatform.go.env.GOOS;
+  GOARCH = stdenv.targetPlatform.go.env.GOARCH;
   # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
   # Go will nevertheless build a for host system that we will copy over in
   # the install phase.
-  GOHOSTOS = stdenv.buildPlatform.parsed.kernel.name;
-  GOHOSTARCH = goarch stdenv.buildPlatform;
+  GOHOSTOS = stdenv.buildPlatform.go.env.GOOS;
+  GOHOSTARCH = stdenv.buildPlatform.go.env.GOARCH;
 
   # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
   # to be different from CC/CXX
   CC_FOR_TARGET = if isCross then "${targetCC}/bin/${targetCC.targetPrefix}cc" else null;
   CXX_FOR_TARGET = if isCross then "${targetCC}/bin/${targetCC.targetPrefix}c++" else null;
 
-  GOARM = toString (
-    lib.intersectLists [ (stdenv.hostPlatform.parsed.cpu.version or "") ] [ "5" "6" "7" ]
-  );
+  GOARM = stdenv.hostPlatform.go.env.GOARM or "";
   GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
-  # Wasi does not support CGO
-  CGO_ENABLED = if stdenv.targetPlatform.isWasi then 0 else 1;
+  CGO_ENABLED = if stdenv.targetPlatform.go.cgoSupported then 1 else 0;
 
   GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
 
diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
index f03c42af8ae1..07fc10e32322 100644
--- a/pkgs/development/compilers/go/1.24.nix
+++ b/pkgs/development/compilers/go/1.24.nix
@@ -20,27 +20,6 @@ let
 
   skopeoTest = skopeo.override { buildGoModule = buildGo124Module; };
 
-  goarch =
-    platform:
-    {
-      "aarch64" = "arm64";
-      "arm" = "arm";
-      "armv5tel" = "arm";
-      "armv6l" = "arm";
-      "armv7l" = "arm";
-      "i686" = "386";
-      "mips" = "mips";
-      "mips64el" = "mips64le";
-      "mipsel" = "mipsle";
-      "powerpc64" = "ppc64";
-      "powerpc64le" = "ppc64le";
-      "riscv64" = "riscv64";
-      "s390x" = "s390x";
-      "x86_64" = "amd64";
-      "wasm32" = "wasm";
-    }
-    .${platform.parsed.cpu.name} or (throw "Unsupported system: ${platform.parsed.cpu.name}");
-
   # We need a target compiler which is still runnable at build time,
   # to handle the cross-building case where build != host == target
   targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
@@ -95,25 +74,22 @@ stdenv.mkDerivation (finalAttrs: {
     ./go_no_vendor_checks-1.23.patch
   ];
 
-  GOOS = if stdenv.targetPlatform.isWasi then "wasip1" else stdenv.targetPlatform.parsed.kernel.name;
-  GOARCH = goarch stdenv.targetPlatform;
+  GOOS = stdenv.targetPlatform.go.env.GOOS;
+  GOARCH = stdenv.targetPlatform.go.env.GOARCH;
   # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
   # Go will nevertheless build a for host system that we will copy over in
   # the install phase.
-  GOHOSTOS = stdenv.buildPlatform.parsed.kernel.name;
-  GOHOSTARCH = goarch stdenv.buildPlatform;
+  GOHOSTOS = stdenv.buildPlatform.go.env.GOOS;
+  GOHOSTARCH = stdenv.buildPlatform.go.env.GOARCH;
 
   # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
   # to be different from CC/CXX
   CC_FOR_TARGET = if isCross then "${targetCC}/bin/${targetCC.targetPrefix}cc" else null;
   CXX_FOR_TARGET = if isCross then "${targetCC}/bin/${targetCC.targetPrefix}c++" else null;
 
-  GOARM = toString (
-    lib.intersectLists [ (stdenv.hostPlatform.parsed.cpu.version or "") ] [ "5" "6" "7" ]
-  );
+  GOARM = stdenv.hostPlatform.go.env.GOARM or "";
   GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
-  # Wasi does not support CGO
-  CGO_ENABLED = if stdenv.targetPlatform.isWasi then 0 else 1;
+  CGO_ENABLED = if stdenv.targetPlatform.go.cgoSupported then 1 else 0;
 
   GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
 
diff --git a/pkgs/development/compilers/go/binary.nix b/pkgs/development/compilers/go/binary.nix
index aa993542249f..9f881c0572db 100644
--- a/pkgs/development/compilers/go/binary.nix
+++ b/pkgs/development/compilers/go/binary.nix
@@ -6,31 +6,24 @@
   hashes,
 }:
 let
-  toGoKernel = platform: if platform.isDarwin then "darwin" else platform.parsed.kernel.name;
+  inherit (stdenv.hostPlatform.go.env) GOOS GOARCH;
 
-  toGoCPU =
-    platform:
-    {
-      "i686" = "386";
-      "x86_64" = "amd64";
-      "aarch64" = "arm64";
-      "armv6l" = "armv6l";
-      "armv7l" = "armv6l";
-      "powerpc64le" = "ppc64le";
-      "riscv64" = "riscv64";
-    }
-    .${platform.parsed.cpu.name} or (throw "Unsupported CPU ${platform.parsed.cpu.name}");
-
-  toGoPlatform = platform: "${toGoKernel platform}-${toGoCPU platform}";
-
-  platform = toGoPlatform stdenv.hostPlatform;
+  # ARM releases are for "armv6l", but all platforms except for Linux use "arm"
+  # in the file name.
+  # TODO: we should be using "filename" field from JSON.
+  inherit (stdenv.hostPlatform) isAarch32 isLinux;
+  isArmv5 = isAarch32 && lib.versionOlder stdenv.hostPlatform.parsed.cpu.version "6";
+  distArch = if isAarch32 then "armv6l" else GOARCH;
+  fileArch = if isLinux && isAarch32 then "armv6l" else GOARCH;
 in
 stdenv.mkDerivation {
-  name = "go-${version}-${platform}-bootstrap";
+  name = "go-${version}-${GOOS}-${GOARCH}-bootstrap";
 
   src = fetchurl {
-    url = "https://go.dev/dl/go${version}.${platform}.tar.gz";
-    sha256 = hashes.${platform} or (throw "Missing Go bootstrap hash for platform ${platform}");
+    url = "https://go.dev/dl/go${version}.${GOOS}-${fileArch}.tar.gz";
+    sha256 =
+      hashes.${"${GOOS}-${distArch}"}
+        or (throw "Missing Go bootstrap hash for platform ${stdenv.hostPlatform.config}");
   };
 
   # We must preserve the signature on Darwin
@@ -52,5 +45,6 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd3;
     maintainers = lib.teams.golang.members;
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    broken = isArmv5;
   };
 }
