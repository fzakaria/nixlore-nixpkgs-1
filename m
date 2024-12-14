From: "Nishimara" <me@nishimara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfs2btrfs: set updateScript
Date: Sat, 14 Dec 2024 02:11:29 +0000
Message-ID: <365081.patch.aaa48a9065ff@nixpkgs.nixlore.dev>
In-Reply-To: <365081@nixpkgs.nixlore.dev>
References: <365081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365081/commits/aaa48a9065ffae7e4964d61bd860123de1dc9aa3
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfs2btrfs/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nt/ntfs2btrfs/package.nix b/pkgs/by-name/nt/ntfs2btrfs/package.nix
index 651a9b73209e..2031938b40c6 100644
--- a/pkgs/by-name/nt/ntfs2btrfs/package.nix
+++ b/pkgs/by-name/nt/ntfs2btrfs/package.nix
@@ -2,10 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
+
   cmake,
+  pkg-config,
+
   fmt,
   lzo,
-  pkg-config,
   zlib,
   zstd,
 }:
@@ -33,6 +36,8 @@ stdenv.mkDerivation rec {
     zstd
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CLI tool which does in-place conversion of Microsoft's NTFS filesystem to the open-source filesystem Btrfs";
     homepage = "https://github.com/maharmstone/ntfs2btrfs";
