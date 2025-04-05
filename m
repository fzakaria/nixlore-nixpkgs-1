From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fangfrisch: add update script
Date: Sat, 05 Apr 2025 13:40:53 +0000
Message-ID: <396345.patch.dc259713565d@nixpkgs.nixlore.dev>
In-Reply-To: <396345@nixpkgs.nixlore.dev>
References: <396345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396345/commits/dc259713565daa86a68ef34140754ebcc3856ad1
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fangfrisch/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fa/fangfrisch/package.nix b/pkgs/by-name/fa/fangfrisch/package.nix
index 48e1726c7518..42e854feb3c5 100644
--- a/pkgs/by-name/fa/fangfrisch/package.nix
+++ b/pkgs/by-name/fa/fangfrisch/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  nix-update-script,
 }:
 let
   version = "1.9.2";
@@ -30,6 +31,8 @@ python3.pkgs.buildPythonApplication {
 
   pythonImportsCheck = [ "fangfrisch" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Update and verify unofficial Clam Anti-Virus signatures";
     homepage = "https://github.com/rseichter/fangfrisch";
