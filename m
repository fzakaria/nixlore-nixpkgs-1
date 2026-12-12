From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] debian-goodies: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:22:04 +0000
Message-ID: <601098.patch.6a6f2fcfcea1@nixpkgs.nixlore.dev>
In-Reply-To: <601098@nixpkgs.nixlore.dev>
References: <601098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601098/commits/6a6f2fcfcea1ceee0d567d42cc05c241b4c2830c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debian-goodies/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/de/debian-goodies/package.nix b/pkgs/by-name/de/debian-goodies/package.nix
index d5c51ddefbfd..d8180347ec80 100644
--- a/pkgs/by-name/de/debian-goodies/package.nix
+++ b/pkgs/by-name/de/debian-goodies/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  bashNonInteractive,
   curl,
   dialog,
   installShellFiles,
@@ -30,11 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "curl" "${curl}/bin/curl"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the shell scripts
     perl
     python3
   ];
