From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.lineedit: Added passthru.updateScript
Date: Tue, 25 Jun 2024 12:55:36 +0000
Message-ID: <322411.patch.0b94000ad6b1@nixpkgs.nixlore.dev>
In-Reply-To: <322411@nixpkgs.nixlore.dev>
References: <322411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322411/commits/0b94000ad6b1d94024255452831ec1014cfab4d8
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lineedit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/lineedit/default.nix b/pkgs/development/python-modules/lineedit/default.nix
index 51f5e5a83407..480d604d9542 100644
--- a/pkgs/development/python-modules/lineedit/default.nix
+++ b/pkgs/development/python-modules/lineedit/default.nix
@@ -9,6 +9,7 @@
   pyte,
   ptyprocess,
   pexpect,
+  nix-update-script
 }:
 
 buildPythonPackage rec {
@@ -38,6 +39,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "lineedit" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Readline library based on prompt_toolkit which supports multiple modes";
     homepage = "https://github.com/randy3k/lineedit";
