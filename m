From: "r6t" <git@r6t.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cht-sh: fish shell support
Date: Thu, 26 Dec 2024 20:27:05 +0000
Message-ID: <368406.patch.0937c3ffe913@nixpkgs.nixlore.dev>
In-Reply-To: <368406@nixpkgs.nixlore.dev>
References: <368406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368406/commits/0937c3ffe913ed591ed0d724c082251764d835f3
X-GitHub-Login: r6t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cht-sh/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ch/cht-sh/package.nix b/pkgs/by-name/ch/cht-sh/package.nix
index e8420f86ba84..12be770716b0 100644
--- a/pkgs/by-name/ch/cht-sh/package.nix
+++ b/pkgs/by-name/ch/cht-sh/package.nix
@@ -1,13 +1,13 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  makeWrapper,
-  curl,
-  ncurses,
-  rlwrap,
-  xsel,
+{ lib
+, stdenv
+, fetchFromGitHub
+, unstableGitUpdater
+, makeWrapper
+, curl
+, ncurses
+, rlwrap
+, xsel
+,
 }:
 
 stdenv.mkDerivation {
@@ -33,8 +33,10 @@ stdenv.mkDerivation {
     mkdir -p $out/share/bash-completion/completions $out/share/zsh/site-functions $out/share/fish/{vendor_completions.d,vendor_functions.d}
     mv share/bash_completion.txt $out/share/bash-completion/completions/cht.sh
     cp share/zsh.txt $out/share/zsh/site-functions/_cht
-    sed 's/function cheat.sh/function cht.sh/' share/fish.txt > $out/share/fish/vendor_functions.d/cht.sh.fish
-    echo "complete -c cht.sh -xa '(curl -s cheat.sh/:list)'" > $out/share/fish/vendor_completions.d/cht.sh.fish
+    cp share/fish.txt $out/share/fish/vendor_functions.d/cht.sh.fish
+
+    # Create a fish completion file for cht.sh that wraps cheat.sh completion
+    echo "complete -c cht.sh -w cheat.sh" > $out/share/fish/vendor_completions.d/cht.sh.fish
 
     wrapProgram "$out/bin/cht.sh" \
       --prefix PATH : "${
