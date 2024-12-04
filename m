From: "RedEtherbloom" <etherbloom+github@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-sync: enable automatic package update
Date: Wed, 04 Dec 2024 17:39:42 +0000
Message-ID: <361820.patch.8a3176ac2775@nixpkgs.nixlore.dev>
In-Reply-To: <361820@nixpkgs.nixlore.dev>
References: <361820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361820/commits/8a3176ac2775b40ae62a80b574f2ed01c55ad677
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sync/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
index c08f3f6857b8..3b4f43dc1f23 100644
--- a/pkgs/by-name/gi/git-sync/package.nix
+++ b/pkgs/by-name/gi/git-sync/package.nix
@@ -8,6 +8,7 @@
   gnused,
   makeWrapper,
   inotify-tools,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -51,6 +52,10 @@ stdenv.mkDerivation rec {
       --prefix PATH : $wrap_path
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Script to automatically synchronize a git repository";
     homepage = "https://github.com/simonthum/git-sync";
