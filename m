From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.rchitect: Added passthru.updateScript
Date: Tue, 25 Jun 2024 12:55:37 +0000
Message-ID: <322411.patch.70469e3aac2d@nixpkgs.nixlore.dev>
In-Reply-To: <322411@nixpkgs.nixlore.dev>
References: <322411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322411/commits/70469e3aac2d5eeb0f9593db3f6ea152566ab4ef
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rchitect/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
index dc2f22e97194..a2c8db972955 100644
--- a/pkgs/development/python-modules/rchitect/default.nix
+++ b/pkgs/development/python-modules/rchitect/default.nix
@@ -10,6 +10,7 @@
   rPackages,
   six,
   packaging,
+  nix-update-script
 }:
 
 buildPythonPackage rec {
@@ -50,6 +51,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "rchitect" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Interoperate R with Python";
     homepage = "https://github.com/randy3k/rchitect";
