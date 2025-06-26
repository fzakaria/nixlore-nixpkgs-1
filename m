From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] git-sync: add `fswatch` for `git-sync-on-fswatch`
Date: Thu, 26 Jun 2025 16:47:58 +0000
Message-ID: <420280.patch.2fbbba500486@nixpkgs.nixlore.dev>
In-Reply-To: <420280@nixpkgs.nixlore.dev>
References: <420280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420280/commits/2fbbba5004862d84e449ee1a49deb292cfbd0365
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sync/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
index 338d55af2fad..78a17dea1a0c 100644
--- a/pkgs/by-name/gi/git-sync/package.nix
+++ b/pkgs/by-name/gi/git-sync/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   coreutils,
+  fswatch,
   git,
   gnugrep,
   gnused,
@@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
   wrapperPath = lib.makeBinPath (
     [
       coreutils
+      fswatch
       git
       gnugrep
       gnused
