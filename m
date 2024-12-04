From: "xosnrdev" <successxodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] cargonode: refactor
Date: Wed, 04 Dec 2024 03:53:15 +0000
Message-ID: <361643.patch.9fa93980e8a9@nixpkgs.nixlore.dev>
In-Reply-To: <361643@nixpkgs.nixlore.dev>
References: <361643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361643/commits/9fa93980e8a95d67979d2bf2d7c3743929fb0948
X-GitHub-Login: xosnrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skip specific network-dependent tests during checks.
---
 pkgs/by-name/ca/cargonode/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
index 5893406e5d7e..2b6b95471fd3 100644
--- a/pkgs/by-name/ca/cargonode/package.nix
+++ b/pkgs/by-name/ca/cargonode/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   pkg-config,
   bzip2,
-  git,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,16 +19,19 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-v+Fs2VJrpnIOk9nPRanYYChlR7WOfkXF1kbYOKjOUYc=";
 
-  doCheck = false;
+  checkFlags = [
+    # Skip test that requires network access
+    "--skip test_download_file"
+    "--skip test_extract_zip"
+    "--skip test_invalid_download_url"
+    "--skip test_create_package"
+    "--skip test_init_package"
+  ];
 
   nativeBuildInputs = [
     pkg-config
   ];
 
-  nativeCheckInputs = [
-    git
-  ];
-
   meta = {
     description = "Unified tooling for Node.js";
     mainProgram = "cargonode";
