From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openh264: use meson
Date: Fri, 02 Feb 2024 13:11:41 +0000
Message-ID: <285797.patch.55aed69b395e@nixpkgs.nixlore.dev>
In-Reply-To: <285797@nixpkgs.nixlore.dev>
References: <285797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285797/commits/55aed69b395ec1810009f4014ab9bec9eef58e5a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openh264/package.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/openh264/package.nix b/pkgs/by-name/op/openh264/package.nix
index e304d1e60b28..3c4fcb86ac9a 100644
--- a/pkgs/by-name/op/openh264/package.nix
+++ b/pkgs/by-name/op/openh264/package.nix
@@ -1,6 +1,10 @@
 { lib
 , fetchFromGitHub
+, gtest
+, meson
 , nasm
+, ninja
+, pkg-config
 , stdenv
 , windows
 }:
@@ -19,26 +23,19 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [
+    meson
     nasm
+    ninja
+    pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isWindows [
+  buildInputs = [
+    gtest
+  ] ++ lib.optionals stdenv.hostPlatform.isWindows [
     windows.pthreads
   ];
 
-  # TODO: refine ARCH and OS
-  makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}cc"
-    "CXX=${stdenv.cc.targetPrefix}c++"
-    "PREFIX=${placeholder "out"}"
-    "ARCH=${stdenv.hostPlatform.linuxArch}"
-  ] ++ lib.optionals stdenv.hostPlatform.isWindows [ "OS=mingw_nt" ];
-
-  enableParallelBuilding = true;
-
-  hardeningDisable = lib.optionals stdenv.hostPlatform.isWindows [
-    "stackprotector"
-  ];
+  strictDeps = true;
 
   meta = {
     homepage = "https://www.openh264.org";
