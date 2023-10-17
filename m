From: "Julius Marozas" <marozas.julius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use fetchFromGitHub
Date: Tue, 17 Oct 2023 03:27:43 +0000
Message-ID: <261549.patch.9cbd912fd90b@nixpkgs.nixlore.dev>
In-Reply-To: <261549@nixpkgs.nixlore.dev>
References: <261549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261549/commits/9cbd912fd90be3af588ad665ad6c00ff6ae7b2e3
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/key/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
index b00d5680a6dd..bc61e11a609b 100644
--- a/pkgs/applications/science/logic/key/default.nix
+++ b/pkgs/applications/science/logic/key/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, fetchurl
+, fetchFromGitHub
 , jdk
 , gradle
 , git
@@ -15,16 +15,17 @@
 let
   pname = "key";
   version = "2.12.1";
-  src = fetchurl {
-    url = "https://github.com/KeYProject/key/archive/refs/tags/KEY-${version}.tar.gz";
-    sha256 = "sha256-yH64KZITKJuVVh9yVDp4rjS4KQg7ZL0txRZ497MfYq0=";
+  src = fetchFromGitHub {
+    owner = "KeYProject";
+    repo = "key";
+    rev = "KEY-${version}";
+    sha256 = "sha256-DZaoCb7rYAp6kskYc1rJ16sErxlAH0cDPDqBItudMnA=";
   };
-  sourceRoot = "key-KEY-${version}";
 
   # fake build to pre-download deps into fixed-output derivation
   deps = stdenv.mkDerivation {
     pname = "${pname}-deps";
-    inherit version src sourceRoot;
+    inherit version src;
     nativeBuildInputs = [ gradle perl git ];
     buildPhase = ''
       export GRADLE_USER_HOME=$(mktemp -d)
@@ -43,7 +44,7 @@ let
     outputHash = "sha256-DiwqRCrgJtNYGrOABAHbmSyZcRzrFMtAmS+d0DaD6f4=";
   };
 in stdenv.mkDerivation rec {
-  inherit pname version src sourceRoot;
+  inherit pname version src;
 
   nativeBuildInputs = [
     jdk
