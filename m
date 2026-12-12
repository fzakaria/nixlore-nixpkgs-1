From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] meteor: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:45:43 +0000
Message-ID: <601197.patch.18ae681208d5@nixpkgs.nixlore.dev>
In-Reply-To: <601197@nixpkgs.nixlore.dev>
References: <601197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601197/commits/18ae681208d5fbbb1bbc296cb5b274da5ff1de96
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meteor/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/me/meteor/package.nix b/pkgs/by-name/me/meteor/package.nix
index 90e7b48aaa1c..fa093b69c459 100644
--- a/pkgs/by-name/me/meteor/package.nix
+++ b/pkgs/by-name/me/meteor/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  bashNonInteractive,
   zlib,
   curl,
   xz,
@@ -32,6 +33,12 @@ stdenv.mkDerivation {
   pname = "meteor";
   src = srcs.${system} or (throw "unsupported system ${system}");
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of npm, node-gyp and the other scripts in the packages
+  buildInputs = [ bashNonInteractive ];
+
   #dontStrip = true;
 
   sourceRoot = ".meteor";
