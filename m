From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.ezdxf: cleanup
Date: Fri, 28 Mar 2025 07:56:55 +0000
Message-ID: <393920.patch.5f419f6241f4@nixpkgs.nixlore.dev>
In-Reply-To: <393920@nixpkgs.nixlore.dev>
References: <393920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393920/commits/5f419f6241f4d965974c6494b57a7d629afa2ab1
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ezdxf/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index f80e7513d655..91a1d77caa89 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   pyparsing,
   typing-extensions,
@@ -23,8 +22,6 @@ buildPythonPackage rec {
 
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
-
   src = fetchFromGitHub {
     owner = "mozman";
     repo = "ezdxf";
@@ -71,7 +68,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python package to read and write DXF drawings (interface to the DXF file format)";
     mainProgram = "ezdxf";
-    homepage = "https://github.com/mozman/ezdxf/";
+    homepage = "https://ezdxf.mozman.at/";
+    changelog = "https://github.com/mozman/ezdxf/blob/${src.rev}/notes/pages/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hodapp ];
     platforms = lib.platforms.unix;
