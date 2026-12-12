From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] git-open: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:22:05 +0000
Message-ID: <601098.patch.b4bb6f0f3cd5@nixpkgs.nixlore.dev>
In-Reply-To: <601098@nixpkgs.nixlore.dev>
References: <601098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601098/commits/b4bb6f0f3cd5af1aceb0ad2bec9dc199583c0261
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-open/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/git-open/package.nix b/pkgs/by-name/gi/git-open/package.nix
index dbafc60977df..2d04f8fc7780 100644
--- a/pkgs/by-name/gi/git-open/package.nix
+++ b/pkgs/by-name/gi/git-open/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   xdg-utils,
   gnugrep,
   fetchFromGitHub,
@@ -20,12 +21,18 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-bZOknoRMkPqm1pFFFbvrHrSi90ANLEE5fLcABYHov6Q=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
     pandoc
   ];
 
+  # Shebang of git-open
+  buildInputs = [ bashNonInteractive ];
+
   buildPhase = ''
     # marked-man is broken and severly outdated.
     # pandoc with some extra metadata is good enough and produces a by man readable file.
