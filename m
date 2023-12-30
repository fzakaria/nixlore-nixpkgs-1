From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] timidity: fix ALSA plugins load path
Date: Sat, 30 Dec 2023 21:22:45 +0000
Message-ID: <277793.patch.16ed8f4973aa@nixpkgs.nixlore.dev>
In-Reply-To: <277793@nixpkgs.nixlore.dev>
References: <277793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277793/commits/16ed8f4973aac8b42b0e499c3f9b40c29f45535a
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/timidity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/timidity/default.nix b/pkgs/tools/misc/timidity/default.nix
index 65d154476f02..9f189f0e30f6 100644
--- a/pkgs/tools/misc/timidity/default.nix
+++ b/pkgs/tools/misc/timidity/default.nix
@@ -7,7 +7,7 @@
 , libobjc
 , libjack2
 , ncurses
-, alsa-lib
+, alsa-lib-with-plugins
 , buildPackages
 }:
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     libjack2
     ncurses
   ] ++ lib.optionals stdenv.isLinux [
-    alsa-lib
+    alsa-lib-with-plugins
   ] ++ lib.optionals stdenv.isDarwin [
     CoreAudio
     libobjc
