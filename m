From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.caio: fix build on darwin
Date: Wed, 22 May 2024 12:39:02 +0000
Message-ID: <313667.patch.995c2a386c0f@nixpkgs.nixlore.dev>
In-Reply-To: <313667@nixpkgs.nixlore.dev>
References: <313667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313667/commits/995c2a386c0f296bfa97269e3114d911eb48d9ee
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index ee1bdc8dc62f..3314e6242dce 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , aiomisc
 , buildPythonPackage
 , fetchFromGitHub
@@ -27,6 +28,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isClang [
+    "-Wno-error=implicit-function-declaration"
+  ]);
+
   pythonImportsCheck = [
     "caio"
   ];
