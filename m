From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harmonia: 2.0.0 -> 2.0.1
Date: Sat, 07 Dec 2024 21:57:11 +0000
Message-ID: <362948.patch.2551fa34fca1@nixpkgs.nixlore.dev>
In-Reply-To: <362948@nixpkgs.nixlore.dev>
References: <362948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362948/commits/2551fa34fca100aaadacdc52e745d51954cc848a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harmonia/package.nix | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ha/harmonia/package.nix b/pkgs/by-name/ha/harmonia/package.nix
index dfe8906906cf..2dad6fc1693f 100644
--- a/pkgs/by-name/ha/harmonia/package.nix
+++ b/pkgs/by-name/ha/harmonia/package.nix
@@ -1,9 +1,6 @@
 { lib
-, boost
 , fetchFromGitHub
 , libsodium
-, nixVersions
-, nlohmann_json
 , openssl
 , pkg-config
 , rustPlatform
@@ -13,30 +10,21 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "harmonia";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "harmonia";
     rev = "refs/tags/harmonia-v${version}";
-    hash = "sha256-tG8aazgNIuABlh2RkL6Ca0EaryLhP15X+dz2UcwGfOk=";
+    hash = "sha256-tqkTzUdwnTfVuCrcFag7YKgGkiR9srR45e4v0XMXVCY=";
   };
 
-  cargoHash = "sha256-QccBuXZ9YS5w/Dip0qior0EWIbuMgwqjBaeemkJ6GAk=";
+  cargoHash = "sha256-iZbIuYSC/RLmYEhBu46EEzN+WG2RoUJbZegedXkh+Rg=";
 
   doCheck = false;
 
-  nativeBuildInputs = [
-    pkg-config nixVersions.nix_2_24
-  ];
-
-  buildInputs = [
-    boost
-    libsodium
-    openssl
-    nlohmann_json
-    nixVersions.nix_2_24
-  ];
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libsodium openssl ];
 
   passthru = {
     updateScript = nix-update-script {
