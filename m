From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] sc-im: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:14:46 +0000
Message-ID: <600997.patch.78c9351cb764@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997/commits/78c9351cb76434e9673f2cc783e797c22db8f2f8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sc-im/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sc/sc-im/package.nix b/pkgs/by-name/sc/sc-im/package.nix
index a2cf49714f40..cbfc5c281ea0 100644
--- a/pkgs/by-name/sc/sc-im/package.nix
+++ b/pkgs/by-name/sc/sc-im/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
+  coreutils,
   makeWrapper,
   pkg-config,
   which,
@@ -28,14 +30,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
     which
     bison
+    gnuplot # Makefile enables plotting only if gnuplot is in PATH
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of scopen
+    coreutils # env in shebang of scopen
     gnuplot
     libxml2
     libzip
