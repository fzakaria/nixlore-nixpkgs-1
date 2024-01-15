From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ff2mpv: refactor
Date: Mon, 15 Jan 2024 23:51:55 +0000
Message-ID: <281239.patch.8b6bc72049fe@nixpkgs.nixlore.dev>
In-Reply-To: <281239@nixpkgs.nixlore.dev>
References: <281239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281239/commits/8b6bc72049fe0e65fabe268b64427babf48f6544
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ff2mpv/default.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/ff2mpv/default.nix b/pkgs/applications/misc/ff2mpv/default.nix
index b26e09012cf5..5c6a1422db59 100644
--- a/pkgs/applications/misc/ff2mpv/default.nix
+++ b/pkgs/applications/misc/ff2mpv/default.nix
@@ -1,17 +1,17 @@
-{ lib, stdenv, fetchFromGitHub, python3, mpv }:
+{ lib, stdenv, fetchFromGitHub, python3, ruby, mpv }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ff2mpv";
   version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "woodruffw";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-sxUp/JlmnYW2sPDpIO2/q40cVJBVDveJvbQMT70yjP4=";
+    repo = "ff2mpv";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-sxUp/JlmnYW2sPDpIO2/q40cVJBVDveJvbQMT70yjP4=";
   };
 
-  buildInputs = [ python3 mpv ];
+  buildInputs = [ python3 ruby mpv ];
 
   postPatch = ''
     patchShebangs .
@@ -20,9 +20,13 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/lib/mozilla/native-messaging-hosts
-    cp ff2mpv.py $out/bin
+    cp ff2mpv.py ff2mpv $out/bin
     cp ff2mpv.json $out/lib/mozilla/native-messaging-hosts
+
+    runHook postInstall
   '';
 
   meta = {
@@ -30,5 +34,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/woodruffw/ff2mpv";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Enzime ];
+    mainProgram = "ff2mpv.py";
   };
-}
+})
