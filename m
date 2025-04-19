From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] weechat-unwrapped: refactor
Date: Sat, 19 Apr 2025 17:00:51 +0000
Message-ID: <400125.patch.fee0f688b23b@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/fee0f688b23b17a81a3198db7795dcc2d5e55c19
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/irc/weechat/default.nix        | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 1682d7d0a36c..1d79561fc235 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -99,12 +99,12 @@ let
   enabledPlugins = builtins.filter (p: p.enabled) plugins;
 
 in
+
 assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
+
 stdenv.mkDerivation rec {
-  version = "4.6.2";
   pname = "weechat";
-
-  hardeningEnable = [ "pie" ];
+  version = "4.6.2";
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
@@ -121,19 +121,22 @@ stdenv.mkDerivation rec {
 
   cmakeFlags =
     [
-      "-DENABLE_MAN=ON"
-      "-DENABLE_DOC=ON"
-      "-DENABLE_DOC_INCOMPLETE=ON"
-      "-DENABLE_TESTS=${if enableTests then "ON" else "OFF"}"
+      (lib.cmakeBool "ENABLE_MAN" true)
+      (lib.cmakeBool "ENABLE_DOC" true)
+      (lib.cmakeBool "ENABLE_DOC_INCOMPLETE" true)
+      (lib.cmakeBool "ENABLE_TESTS" enableTests)
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DICONV_LIBRARY=${libiconv}/lib/libiconv.dylib" ]
-    ++ map (p: "-D${p.cmakeFlag}=" + (if p.enabled then "ON" else "OFF")) plugins;
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (lib.cmakeFeature "ICONV_LIBRARY" "${libiconv}/lib/libiconv.dylib")
+    ]
+    ++ map (p: lib.cmakeBool p.cmakeFlag p.enabled) plugins;
 
   nativeBuildInputs = [
     cmake
     pkg-config
     asciidoctor
   ] ++ lib.optional enableTests cpputest;
+
   buildInputs =
     [
       ncurses
@@ -153,6 +156,8 @@ stdenv.mkDerivation rec {
     ++ lib.concatMap (p: p.buildInputs) enabledPlugins
     ++ extraBuildInputs;
 
+  hardeningEnable = [ "pie" ];
+
   env.NIX_CFLAGS_COMPILE =
     "-I${python}/include/${python.libPrefix}"
     # Fix '_res_9_init: undefined symbol' error
@@ -168,6 +173,7 @@ stdenv.mkDerivation rec {
   '';
 
   doInstallCheck = true;
+
   installCheckPhase = ''
     $out/bin/weechat --version
   '';
