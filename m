From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.servefile: fix build
Date: Mon, 03 Mar 2025 01:57:45 +0000
Message-ID: <386552.patch.303485eecc4e@nixpkgs.nixlore.dev>
In-Reply-To: <386552@nixpkgs.nixlore.dev>
References: <386552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386552/commits/303485eecc4e841e31b0a6d0d91225ab343cfe3e
X-GitHub-Login: pbsds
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
