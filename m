From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jekyll: fix build on darwin
Date: Mon, 26 Feb 2024 19:35:32 +0000
Message-ID: <291645.patch.1047ca2dfeb2@nixpkgs.nixlore.dev>
In-Reply-To: <291645@nixpkgs.nixlore.dev>
References: <291645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291645/commits/1047ca2dfeb2363f929d8e082614b6854526bc2e
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/jekyll/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/jekyll/default.nix b/pkgs/applications/misc/jekyll/default.nix
index 2b9f1497b765..97b373915452 100644
--- a/pkgs/applications/misc/jekyll/default.nix
+++ b/pkgs/applications/misc/jekyll/default.nix
@@ -1,4 +1,4 @@
-{ lib, bundlerApp, ruby
+{ lib, stdenv, bundlerApp, ruby, defaultGemConfig
 , writeShellScriptBin, makeWrapper
 , withOptionalDependencies ? false
 }:
@@ -30,6 +30,12 @@ in bundlerApp {
     then ./full
     else ./basic;
 
+  gemConfig = defaultGemConfig // lib.optionalAttrs stdenv.cc.isClang {
+    nokogiri = attrs: {
+      buildFlags = [ "--with-cflags=-Wno-error=incompatible-function-pointer-types" ];
+    };
+  };
+
   nativeBuildInputs = [ makeWrapper ];
 
   postBuild = ''
