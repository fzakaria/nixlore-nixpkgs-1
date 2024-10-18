From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lesspipe: use resholve.mkDerivation for overriding
Date: Fri, 18 Oct 2024 23:31:37 +0000
Message-ID: <349658.patch.1ecf0b8385c0@nixpkgs.nixlore.dev>
In-Reply-To: <349658@nixpkgs.nixlore.dev>
References: <349658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349658/commits/1ecf0b8385c0f89c162a5110d031dd4848bbbcb1
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Existing derivation is using resholve's phraseSolution API from its
postInstall. Since that's all just a string, it isn't as easy for end
users to be able to override as it is if everything is defined in a
solutions attrset.
---
 pkgs/tools/misc/lesspipe/default.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index 8fd4689aaeac..da0b35cb57a3 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -18,7 +18,7 @@
 , ncurses
 }:
 
-stdenv.mkDerivation rec {
+resholve.mkDerivation rec {
   pname = "lesspipe";
   version = "2.11";
 
@@ -36,6 +36,9 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs --build configure
     substituteInPlace configure --replace '/etc/bash_completion.d' '/share/bash-completion/completions'
+
+    # resholve doesn't see strings in an array definition
+    substituteInPlace lesspipe.sh --replace 'nodash strings' "nodash ${binutils-unwrapped}/bin/strings"
   '';
 
   configureFlags = [ "--shell=${bash}/bin/bash" "--prefix=/" ];
@@ -45,11 +48,8 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "DESTDIR=$(out)" ];
 
-  postInstall = ''
-    # resholve doesn't see strings in an array definition
-    substituteInPlace $out/bin/lesspipe.sh --replace 'nodash strings' "nodash ${binutils-unwrapped}/bin/strings"
-
-    ${resholve.phraseSolution "lesspipe.sh" {
+  solutions = {
+    lesspipe = {
       scripts = [ "bin/lesspipe.sh" ];
       interpreter = "${bash}/bin/bash";
       inputs = [
@@ -84,8 +84,8 @@ stdenv.mkDerivation rec {
       execer = [
         "cannot:${iconv}/bin/iconv"
       ];
-    }}
-    ${resholve.phraseSolution "lesscomplete" {
+    };
+    lesscomplete = {
       scripts = [ "bin/lesscomplete" ];
       interpreter = "${bash}/bin/bash";
       inputs = [
@@ -104,8 +104,8 @@ stdenv.mkDerivation rec {
         ];
         builtin = [ "setopt" ];
       };
-    }}
-  '';
+    };
+  };
 
   meta = with lib; {
     description = "Preprocessor for less";
