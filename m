From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] darwin.libcxx: init at 19.1.2+apple-sdk-15.5
Date: Tue, 15 Apr 2025 00:41:32 +0000
Message-ID: <398727.patch.e53d3167d9b0@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727/commits/e53d3167d9b010225bcf90069fa4c79691d268ad
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the headers and text-based stubs for the system libc++.

This package is using the newest available version (currently 15.5)
because libc++ uses static availability checks to prevent using features
not supported by older deployment targets.

Co-authored-by: Emily <vcs@emily.moe>
---
 pkgs/os-specific/darwin/libcxx/default.nix | 28 ++++++++++++++++++++++
 pkgs/top-level/darwin-packages.nix         |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/libcxx/default.nix

diff --git a/pkgs/os-specific/darwin/libcxx/default.nix b/pkgs/os-specific/darwin/libcxx/default.nix
new file mode 100644
index 000000000000..f1a0e63833b5
--- /dev/null
+++ b/pkgs/os-specific/darwin/libcxx/default.nix
@@ -0,0 +1,28 @@
+{
+  # Use the text-based stubs and headers from the latest SDK (currently 15.x). This is safe because
+  # using features that are not available on an older deployment target is a hard error.
+  apple-sdk_15,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "libcxx";
+  # Keep this in sync with the corresponding LLVM libc++ version
+  # defined as `_LIBCPP_VERSION` in `usr/include/c++/v1/__config`.
+  version = "19.1.2+apple-sdk-${apple-sdk_15.version}";
+  inherit (apple-sdk_15) src;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/include" "$out/lib"
+    cp -v usr/lib/libc++abi.tbd usr/lib/libc++.1.tbd "$out/lib"
+    ln -s libc++.1.tbd "$out/lib/libc++.tbd"
+    cp -rv usr/include/c++ "$out/include"
+    runHook postInstall
+  '';
+
+  passthru.isLLVM = true;
+})
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 395e7196bd6f..59ff8b3dd349 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -101,6 +101,8 @@ makeScopeWithSplicing' {
 
         libunwind = callPackage ../os-specific/darwin/libunwind { };
 
+        libcxx = callPackage ../os-specific/darwin/libcxx { };
+
         sigtool = callPackage ../os-specific/darwin/sigtool { };
 
         signingUtils = callPackage ../os-specific/darwin/signing-utils { };
