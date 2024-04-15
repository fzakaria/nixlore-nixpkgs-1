From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: remove `usePython` parameter
Date: Mon, 15 Apr 2024 15:21:08 +0000
Message-ID: <304313.patch.9d5b57fde3e1@nixpkgs.nixlore.dev>
In-Reply-To: <304313@nixpkgs.nixlore.dev>
References: <304313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304313/commits/9d5b57fde3e1d66f558846c7caf42afc3dc2ebde
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/default.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index 0013c205f31f..361fd7c53412 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -1,9 +1,7 @@
 { stdenv
 , lib
 , fetchurl
-, fetchpatch
 , coreutils
-, which
 , gnused
 , gnugrep
 , groff
@@ -19,9 +17,6 @@
 , fishPlugins
 , procps
 
-# used to generate autocompletions from manpages and for configuration editing in the browser
-, usePython ? true
-
 , runCommand
 , writeText
 , nixosTests
@@ -270,14 +265,6 @@ let
           -i $out/share/fish/functions/{__fish_print_packages.fish,__fish_print_addresses.fish,__fish_describe_command.fish,__fish_complete_man.fish,__fish_complete_convert_options.fish} \
              $out/share/fish/completions/{cwebp,adb,ezjail-admin,grunt,helm,heroku,lsusb,make,p4,psql,rmmod,vim-addons}.fish
 
-    '' + optionalString usePython ''
-      cat > $out/share/fish/functions/__fish_anypython.fish <<EOF
-      function __fish_anypython
-          echo ${python3.interpreter}
-          return 0
-      end
-      EOF
-
     '' + optionalString stdenv.isLinux ''
       for cur in $out/share/fish/functions/*.fish; do
         sed -e "s|/usr/bin/getent|${getent}/bin/getent|" \
@@ -335,7 +322,7 @@ let
             ) | ${lib.getExe gnugrep} -q 'a href="http://localhost.*Start the Fish Web config'
           '';
           in
-          runCommand "test-web-config" { } ''
+          runCommand "test-web-config" { buildInputs = [ python3 ]; } ''
             HOME=$(mktemp -d)
             ${fish}/bin/fish ${fishScript} && touch $out
           '';
