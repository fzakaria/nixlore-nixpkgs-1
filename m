From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bfg-repo-cleaner: prefer versionCheckHook rather than testers.testVersion
Date: Thu, 30 Jan 2025 14:41:19 +0000
Message-ID: <377995.patch.cb8300fbae92@nixpkgs.nixlore.dev>
In-Reply-To: <377995@nixpkgs.nixlore.dev>
References: <377995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377995/commits/cb8300fbae92c8fe802f979b66bcb341e33c6f56
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/bd352cd67834c983d69adf4080d225dbe28f99ba/doc/stdenv/passthru.chapter.md?plain=1#L84
---
 pkgs/by-name/bf/bfg-repo-cleaner/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bf/bfg-repo-cleaner/package.nix b/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
index d2044dd34c78..f7b73362d43e 100644
--- a/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
+++ b/pkgs/by-name/bf/bfg-repo-cleaner/package.nix
@@ -4,8 +4,7 @@
   fetchurl,
   jre,
   makeWrapper,
-  testers,
-  bfg-repo-cleaner,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -31,9 +30,12 @@ stdenv.mkDerivation rec {
     makeWrapper "${jre}/bin/java" $out/bin/bfg --add-flags "-cp $out/share/java/$jarName com.madgag.git.bfg.cli.Main"
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = bfg-repo-cleaner;
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
 
   meta = with lib; {
     homepage = "https://rtyley.github.io/bfg-repo-cleaner/";
