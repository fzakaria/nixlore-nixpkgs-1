From: "bubblepipe" <bubblepipe42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wamr: 2.2.0 -> 2.3.1
Date: Thu, 19 Jun 2025 17:25:14 +0000
Message-ID: <418206.patch.3f693b170f5d@nixpkgs.nixlore.dev>
In-Reply-To: <418206@nixpkgs.nixlore.dev>
References: <418206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418206/commits/3f693b170f5d935acdafd2e3d36f26104ff60096
X-GitHub-Login: bubblepipe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wamr/package.nix | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/wamr/package.nix b/pkgs/by-name/wa/wamr/package.nix
index 2375774f1b35..f4eee6d8c54b 100644
--- a/pkgs/by-name/wa/wamr/package.nix
+++ b/pkgs/by-name/wa/wamr/package.nix
@@ -7,20 +7,33 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wamr";
-  version = "2.2.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wasm-micro-runtime";
     rev = "WAMR-${finalAttrs.version}";
-    hash = "sha256-Rhn26TRyjkR30+zyosfooOGjhvG+ztYtJVQlRfzWEFo=";
+    hash = "sha256-jrJ9aO/nc6TEUjehMm0deBtCXpx22YBSKyEB/Dzbc3c=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinSdkVersion}"
-  ];
+  postPatch = ''
+        # Remove version.h generation since it already exists and source is read-only
+        substituteInPlace ../../../build-scripts/version.cmake \
+          --replace "configure_file(
+      \''${WAMR_ROOT_DIR}/core/version.h.in
+      \''${WAMR_ROOT_DIR}/core/version.h
+    )" ""
+  '';
+
+  cmakeFlags =
+    [
+      "-DWAMR_BUILD_SIMD=0" # Disable SIMD to avoid fetching simde dependency
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinSdkVersion}"
+    ];
 
   sourceRoot =
     let
@@ -39,7 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/bytecodealliance/wasm-micro-runtime";
     license = licenses.asl20;
     mainProgram = "iwasm";
-    maintainers = with maintainers; [ ereslibre ];
+    maintainers = with maintainers; [
+      ereslibre
+      bubblepipe
+    ];
     platforms = platforms.unix;
   };
 })
