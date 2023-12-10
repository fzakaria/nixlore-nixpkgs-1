From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timidity: fix ALSA plugins load path
Date: Sun, 10 Dec 2023 11:40:44 +0000
Message-ID: <273326.patch.d2744ff13759@nixpkgs.nixlore.dev>
In-Reply-To: <273326@nixpkgs.nixlore.dev>
References: <273326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273326/commits/d2744ff13759829e70abc5496c535325a3dd2953
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/timidity/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/misc/timidity/default.nix b/pkgs/tools/misc/timidity/default.nix
index 65d154476f02..017d97afe084 100644
--- a/pkgs/tools/misc/timidity/default.nix
+++ b/pkgs/tools/misc/timidity/default.nix
@@ -8,7 +8,9 @@
 , libjack2
 , ncurses
 , alsa-lib
+, alsa-plugins
 , buildPackages
+, makeWrapper
 }:
 
 stdenv.mkDerivation rec {
@@ -28,7 +30,10 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ pkg-config ]
+    ++ lib.optionals stdenv.isLinux [ makeWrapper ]
     ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [ memstreamHook ];
+
+
   buildInputs = [
     libjack2
     ncurses
@@ -83,6 +88,12 @@ stdenv.mkDerivation rec {
     substituteAllInPlace $out/share/timidity/timidity.cfg
     tar --strip-components=1 -xf $instruments -C $out/share/timidity/
   '';
+
+  postFixup = lib.optionalString stdenv.isLinux ''
+    wrapProgram $out/bin/timidity \
+      --set-default ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib
+  '';
+
   # This fixup step is unnecessary and fails on Darwin
   dontRewriteSymlinks = stdenv.isDarwin;
 
