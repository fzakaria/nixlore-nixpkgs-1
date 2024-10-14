From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] saunafs: add VM test to passthru.test
Date: Mon, 14 Oct 2024 14:00:07 +0000
Message-ID: <348537.patch.7d56d281393a@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537/commits/7d56d281393a907d7eb8fbddedaa137d52c51bc6
X-GitHub-Login: yuanwang-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saunafs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
index f92db67558f4..054a26f9e394 100644
--- a/pkgs/by-name/sa/saunafs/package.nix
+++ b/pkgs/by-name/sa/saunafs/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  nixosTests,
   fetchFromGitHub,
   cmake,
   asciidoc,
@@ -64,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/bin/sfsmount $out/bin/mount.saunafs
   '';
 
+  passthru.tests = nixosTests.saunafs;
+
   meta = with lib; {
     description = "Distributed POSIX file system";
     homepage = "https://saunafs.com";
