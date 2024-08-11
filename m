From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] git-igitt: add update script
Date: Sun, 11 Aug 2024 16:10:32 +0000
Message-ID: <333939.patch.d75527dd5e31@nixpkgs.nixlore.dev>
In-Reply-To: <333939@nixpkgs.nixlore.dev>
References: <333939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333939/commits/d75527dd5e3132dbb2e97fd51cc4736b9792c4d1
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-igitt/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gi/git-igitt/package.nix b/pkgs/by-name/gi/git-igitt/package.nix
index 19183790b8ea..59a625bc6cc9 100644
--- a/pkgs/by-name/gi/git-igitt/package.nix
+++ b/pkgs/by-name/gi/git-igitt/package.nix
@@ -6,6 +6,7 @@
   libgit2,
   oniguruma,
   zlib,
+  nix-update-script,
 }:
 
 let
@@ -36,6 +37,8 @@ rustPlatform.buildRustPackage {
     RUSTONIG_SYSTEM_LIBONIG = true;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Interactive, cross-platform Git terminal application with clear git graphs arranged for your branching model";
     homepage = "https://github.com/mlange-42/git-igitt";
