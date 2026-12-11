From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] shocco: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:14:47 +0000
Message-ID: <600997.patch.1c6cdf9e26d2@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997/commits/1c6cdf9e26d2984a800609ad92987b6e1e99b30d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shocco/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/sh/shocco/package.nix b/pkgs/by-name/sh/shocco/package.nix
index 3c9a982b864a..a8e2cbb35666 100644
--- a/pkgs/by-name/sh/shocco/package.nix
+++ b/pkgs/by-name/sh/shocco/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   perlPackages,
   python3,
 }:
@@ -20,9 +21,21 @@ stdenv.mkDerivation (finalAttrs: {
   prePatch = ''
     # Don't change $PATH
     substituteInPlace configure --replace PATH= NIRVANA=
+    # Accept MARKDOWN=... the same way as PYGMENTIZE=...
+    substituteInPlace configure \
+      --replace-fail 'markdown Markdown.pl' 'markdown Markdown.pl $MARKDOWN'
   '';
 
+  configureFlags = [
+    "MARKDOWN=${lib.getExe' perlPackages.TextMarkdown "Markdown.pl"}"
+    "PYGMENTIZE=${lib.getExe' python3.pkgs.pygments "pygmentize"}"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebang of shocco
     perlPackages.TextMarkdown
     python3.pkgs.pygments
   ];
