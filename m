From: "fumnanya" <fmowete@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yaak: 2025.1.2 -> 2025.4.0
Date: Sun, 13 Jul 2025 18:21:33 +0000
Message-ID: <424876.patch.89479fdc3db2@nixpkgs.nixlore.dev>
In-Reply-To: <424876@nixpkgs.nixlore.dev>
References: <424876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424876/commits/89479fdc3db2853721c4b52796393352f184a97a
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaak/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index 4987d62a2039..7f26b54b8cd3 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -20,27 +20,29 @@
   makeWrapper,
   nix-update-script,
   stdenv,
+  cacert,
+  lld,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yaak";
-  version = "2025.1.2";
+  version = "2025.4.0";
 
   src = fetchFromGitHub {
     owner = "mountain-loop";
     repo = "yaak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gD6gp7Qtf162zpRY0b3+g98GSH2aY07s2Auv4+lmbXQ=";
+    hash = "sha256-XSIgxCpN/6C3P8RbXOfRIjGpjvp937jtmif3AFDEJcQ=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-4D7ETUOLixpFB4luqQlwkGR/C6Ke6+ZmPg3dKKkrw7c=";
+    hash = "sha256-S1YEJUgIdcfqqObKOeQyalEnHXtycVoSO5zFjhwikcM=";
   };
 
   useFetchCargoVendor = true;
 
-  cargoHash = "sha256-YxOSfSyn+gUsw0HeKrkXZg568X9CAY1UWKnGHHWCC78=";
+  cargoHash = "sha256-J1TSbTorHga7kyNTuFsu77LlGdrwa81TtYr3c58BpSE=";
 
   cargoRoot = "src-tauri";
 
@@ -53,6 +55,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     protobuf
     perl
     makeWrapper
+    cacert
+    lld
   ];
 
   buildInputs =
