From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python313Packages.servefile: fix build
Date: Sat, 01 Feb 2025 08:21:01 +0000
Message-ID: <378470.patch.1fd0c9b972f5@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/1fd0c9b972f583b6e11ceeedf46690c7367bfd58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/290702043
---
 pkgs/development/python-modules/servefile/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/servefile/default.nix b/pkgs/development/python-modules/servefile/default.nix
index 82451b5d8716..a74fc852bc12 100644
--- a/pkgs/development/python-modules/servefile/default.nix
+++ b/pkgs/development/python-modules/servefile/default.nix
@@ -1,9 +1,11 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  legacy-cgi,
   lib,
   pyopenssl,
   pytestCheckHook,
+  pythonAtLeast,
   requests,
 }:
 
@@ -19,7 +21,9 @@ buildPythonPackage rec {
     hash = "sha256-hIqXwhmvstCslsCO973oK5FF2c8gZJ0wNUI/z8W+OjU=";
   };
 
-  propagatedBuildInputs = [ pyopenssl ];
+  dependencies = [
+    pyopenssl
+  ] ++ lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
 
   nativeCheckInputs = [
     pytestCheckHook
