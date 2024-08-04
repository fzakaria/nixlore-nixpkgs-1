From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi: cleanup wrapper
Date: Sun, 04 Aug 2024 15:48:36 +0000
Message-ID: <332274.patch.a2114a30edbb@nixpkgs.nixlore.dev>
In-Reply-To: <332274@nixpkgs.nixlore.dev>
References: <332274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332274/commits/a2114a30edbb2d464693cbb0b4c77f05c99d6c26
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove redundant parameters
- Make the default deps can be referenced to change
---
 pkgs/by-name/ya/yazi/package.nix | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index 4378f814eea5..d926af0698ff 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -4,25 +4,13 @@
   runCommand,
   makeWrapper,
 
-  extraPackages ? [ ],
-  optionalDeps ? [
-    jq
-    poppler_utils
-    _7zz
-    ffmpegthumbnailer
-    fd
-    ripgrep
-    fzf
-    zoxide
-    imagemagick
-    chafa
-  ],
+  runtimeDeps ? (ps: ps),
 
   # deps
   file,
   yazi-unwrapped,
 
-  # optional deps
+  # default optional deps
   jq,
   poppler_utils,
   _7zz,
@@ -41,7 +29,19 @@
 }:
 
 let
-  runtimePaths = [ file ] ++ optionalDeps ++ extraPackages;
+  defaultDeps = [
+    jq
+    poppler_utils
+    _7zz
+    ffmpegthumbnailer
+    fd
+    ripgrep
+    fzf
+    zoxide
+    imagemagick
+    chafa
+  ];
+  runtimePaths = [ file ] ++ (runtimeDeps defaultDeps);
 
   settingsFormat = formats.toml { };
 
