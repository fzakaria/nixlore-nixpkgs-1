From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unparam: 0-unstable-2025-03-01 -> 0-unstable-2026-11-02
Date: Sat, 12 Dec 2026 14:45:48 +0000
Message-ID: <601383.patch.ffe8838403fc@nixpkgs.nixlore.dev>
In-Reply-To: <601383@nixpkgs.nixlore.dev>
References: <601383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601383/commits/ffe8838403fc497aa7599b354b7c67ad82fa81fe
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unparam/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unparam/package.nix b/pkgs/by-name/un/unparam/package.nix
index 67ef180c6456..160ae2b9437b 100644
--- a/pkgs/by-name/un/unparam/package.nix
+++ b/pkgs/by-name/un/unparam/package.nix
@@ -2,23 +2,26 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule {
   pname = "unparam";
-  version = "0-unstable-2025-03-01";
+  version = "0-unstable-2026-11-02";
 
   src = fetchFromGitHub {
     owner = "mvdan";
     repo = "unparam";
-    rev = "0df0534333a487d07b143c1b2c2e0046671d2d63";
-    hash = "sha256-k/BgHvjB3fXz4CWTHRFja/EiGlof/c80jhRb91FaINs=";
+    rev = "394cd0a56cd513bd0494ee5c8fca9672653b183d";
+    hash = "sha256-TDDofymP/5kbzTKcSCh8Ez9KSD6Z/LQR88Eq5CmYmeo=";
   };
 
-  vendorHash = "sha256-Q7q0NZgofxChaSpYL5dS4NDadwfrXlLtkG/F7tGJuhA=";
+  vendorHash = "sha256-txYjynxJzaXd6vUgc0rh4kj7+bq1BArqm+dz9b4oKFI=";
 
   subPackages = [ "." ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Find unused parameters in Go";
     homepage = "https://github.com/mvdan/unparam";
