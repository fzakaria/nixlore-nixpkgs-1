From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] filesender: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 05:58:45 +0000
Message-ID: <601174.patch.279e814311d4@nixpkgs.nixlore.dev>
In-Reply-To: <601174@nixpkgs.nixlore.dev>
References: <601174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601174/commits/279e814311d46e8462483bae88e5ee9fedc97607
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72dc5c90d7dc96978d20beab853babe413750010)
---
 pkgs/by-name/fi/filesender/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
index 290080bd7708..34b8676f5501 100644
--- a/pkgs/by-name/fi/filesender/package.nix
+++ b/pkgs/by-name/fi/filesender/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   php,
   nixosTests,
   nix-update-script,
@@ -17,6 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-IK8r0wqP2tEo1gtH4fPF5/hfXtR7rSwVUJ/Yci98kiY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of the scripts, such as StorageFilesystemForward/pREST/pREST
+  buildInputs = [ bashNonInteractive ];
+
   patches = [
     # /nix/store is read-only, but filesender searches config and logs inside
     # of installation directory. This patch changes search directories to
