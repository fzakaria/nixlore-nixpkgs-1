From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] saunafs: add VM test to passthru.test
Date: Tue, 08 Oct 2024 20:09:20 +0000
Message-ID: <347337.patch.1fea71d3f44f@nixpkgs.nixlore.dev>
In-Reply-To: <347337@nixpkgs.nixlore.dev>
References: <347337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347337/commits/1fea71d3f44fd79ef331ec1c6646988df6794afb
X-GitHub-Login: markuskowa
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
