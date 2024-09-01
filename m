From: "uima" <43342441+uimataso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review that use `patchShebangs` instead of `sed`
Date: Sun, 01 Sep 2024 11:57:56 +0000
Message-ID: <338786.patch.484832887ec1@nixpkgs.nixlore.dev>
In-Reply-To: <338786@nixpkgs.nixlore.dev>
References: <338786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338786/commits/484832887ec1a9e00ddad20c863360c83a39b082
X-GitHub-Login: uimataso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Franz Pletz <fpletz@fnordicwalking.de>
---
 pkgs/misc/tmux-plugins/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 2cb977572db7..059e3762bbbe 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -224,10 +224,9 @@ in rec {
       sha256 = "sha256-kIhJKgo1BDTeFyAPa//f/TrhPfV9Rfk9y4qMhIpCydk=";
     };
     nativeBuildInputs = [ pkgs.makeWrapper ];
+    buildInputs = [ pkgs.python3 ];
     postInstall = ''
-      for f in extrakto.py extrakto_plugin.py; do
-        sed -i -e 's|#!/usr/bin/env python3|#!${pkgs.python3}/bin/python3|g' $target/$f
-      done
+     patchShebangs extrakto.py extrakto_plugin.py
 
       wrapProgram $target/scripts/open.sh \
         --prefix PATH : ${ with pkgs; lib.makeBinPath
