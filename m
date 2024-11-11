From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bindiff: init at 8-unstable-2024-11-11
Date: Mon, 11 Nov 2024 16:43:16 +0000
Message-ID: <355232.patch.4e485924299f@nixpkgs.nixlore.dev>
In-Reply-To: <355232@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232/commits/4e485924299fc0c1249df1094660c069fc093179
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../allow-compilation-without-ida.patch       | 13 +++
 pkgs/by-name/bi/bindiff/package.nix           | 96 +++++++++++++++++++
 pkgs/by-name/id/ida-sdk_8/package.nix         |  2 +-
 3 files changed, 110 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/bi/bindiff/allow-compilation-without-ida.patch
 create mode 100644 pkgs/by-name/bi/bindiff/package.nix

diff --git a/pkgs/by-name/bi/bindiff/allow-compilation-without-ida.patch b/pkgs/by-name/bi/bindiff/allow-compilation-without-ida.patch
new file mode 100644
index 000000000000..3c47f700dba4
--- /dev/null
+++ b/pkgs/by-name/bi/bindiff/allow-compilation-without-ida.patch
@@ -0,0 +1,13 @@
+diff --git a/cmake/BinDiffDeps.cmake b/cmake/BinDiffDeps.cmake
+index 057b978..3db6749 100644
+--- a/cmake/BinDiffDeps.cmake
++++ b/cmake/BinDiffDeps.cmake
+@@ -29,6 +29,8 @@ if(NOT sqlite_POPULATED)
+ endif()
+ 
+ # Setup IDA SDK. Uses FindIdaSdk.cmake from BinExport
++if(BINEXPORT_ENABLE_IDAPRO)
+ find_package(IdaSdk)
++endif()
+ 
+ find_package(Protobuf 3.14 REQUIRED) # Make protobuf_generate_cpp available
diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
new file mode 100644
index 000000000000..4f4bb97a131b
--- /dev/null
+++ b/pkgs/by-name/bi/bindiff/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchzip,
+
+  cmake,
+  ninja,
+  git,
+
+  binexport,
+  boost183,
+
+  nix-update-script,
+
+  enableIDA ? false,
+}:
+let
+  binexport' = binexport.override { inherit enableIDA; };
+
+  # needs a fixed version:
+  # https://github.com/google/bindiff/blob/c8972f08a3438049f2f5e81439a70ee56f95c549/cmake/BinDiffDeps.cmake#L16-L19
+  sqlite = fetchzip {
+    url = "https://sqlite.org/2024/sqlite-amalgamation-3450100.zip";
+    hash = "sha256-bJoMjirsBjm2Qk9KPiy3yV3+8b/POlYe76/FQbciHro=";
+  };
+
+  inherit (stdenv.hostPlatform.extensions) sharedLibrary;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bindiff";
+  version = "8-unstable-2024-11-11";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "bindiff";
+    rev = "c8972f08a3438049f2f5e81439a70ee56f95c549";
+    hash = "sha256-5EVlrQqtzPPrjmoCJ/SlvSo2bRklvwveslPfeq8CN6A=";
+  };
+
+  patches = [ ./allow-compilation-without-ida.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    git
+  ];
+
+  buildInputs = [
+    boost183
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "BINDIFF_BINEXPORT_DIR" "${binexport'.src}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_SQLITE" "${sqlite}")
+  ] ++ binexport'.cmakeFlags;
+
+  postInstall =
+    ''
+      mkdir -p $out/bin
+    ''
+    + lib.optionalString enableIDA ''
+      mkdir -p $out/lib
+      mv $out/bindiff-prefix/bindiff*_ida*${sharedLibrary} $out/lib
+    ''
+    + ''
+      mv $out/bindiff-prefix/bindiff* $out/bin
+    ''
+    + ''
+      rmdir $out/bindiff-prefix
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Quickly find differences and similarities in disassembled code";
+    longDescription = ''
+      BinDiff doesn't compile the IDA plugin by default as it requires a copy
+      of the proprietary IDA SDK.
+
+      If you use IDA, you can override this package with `enableIDA` set to true:
+      ```nix
+        bindiff.override { enableIDA = true; }
+      ```
+      Note that this would render the entire package unfree and non-redistributable
+      due to the closed-source, proprietary nature of IDA and its SDK.
+    '';
+    homepage = "https://zynamics.com/bindiff.html";
+    license = with lib.licenses; [ asl20 ];
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    maintainers = with lib.maintainers; [
+      pluiedev
+      BonusPlay
+    ];
+  };
+})
diff --git a/pkgs/by-name/id/ida-sdk_8/package.nix b/pkgs/by-name/id/ida-sdk_8/package.nix
index 9743b3c2933c..a9d2af730911 100644
--- a/pkgs/by-name/id/ida-sdk_8/package.nix
+++ b/pkgs/by-name/id/ida-sdk_8/package.nix
@@ -55,7 +55,7 @@ stdenvNoCC.mkDerivation (
       description = "SDK for the IDA decompiler and disassembler";
       homepage = "https://hex-rays.com";
       license = with lib.licenses; [ unfree ];
-      platforms = with lib.platforms; linux ++ darwin ++ windows;
+      platforms = with lib.platforms; lib.intersectLists x86 (unix ++ windows);
       maintainers = with lib.maintainers; [ pluiedev ];
     };
   }
