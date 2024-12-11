From: "Chris Hammill" <cfhammill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.encodec: replace torch*-bin with torch*
Date: Wed, 11 Dec 2024 01:02:15 +0000
Message-ID: <364079.patch.78017dd605e3@nixpkgs.nixlore.dev>
In-Reply-To: <364079@nixpkgs.nixlore.dev>
References: <364079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364079/commits/78017dd605e37b4557a5dfd7ab1cc8ed39b74177
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having this package use torch-bin by default causes problems with multiple versions of torch ending up in the closure, users can still opt to use torch*-bin by overriding.
---
 pkgs/development/python-modules/encodec/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/encodec/default.nix b/pkgs/development/python-modules/encodec/default.nix
index 6c8c363e75ec..2e271b643bac 100644
--- a/pkgs/development/python-modules/encodec/default.nix
+++ b/pkgs/development/python-modules/encodec/default.nix
@@ -6,8 +6,8 @@
   # dependencies
   einops,
   numpy,
-  torch-bin,
-  torchaudio-bin,
+  torch,
+  torchaudio,
 }:
 
 buildPythonPackage rec {
@@ -25,8 +25,8 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     einops
     numpy
-    torch-bin
-    torchaudio-bin
+    torch
+    torchaudio
   ];
 
   pythonImportsCheck = [ "encodec" ];
