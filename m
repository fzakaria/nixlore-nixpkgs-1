From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mtdutils: replace hardcoded /bin/mount in mount.ubifs
Date: Mon, 07 Oct 2024 03:37:03 +0000
Message-ID: <347005.patch.ca009870032d@nixpkgs.nixlore.dev>
In-Reply-To: <347005@nixpkgs.nixlore.dev>
References: <347005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347005/commits/ca009870032d9d93a2753c9e698f9a95d5062966
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtdutils/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mt/mtdutils/package.nix b/pkgs/by-name/mt/mtdutils/package.nix
index 1b399d3c4135..15359970cfca 100644
--- a/pkgs/by-name/mt/mtdutils/package.nix
+++ b/pkgs/by-name/mt/mtdutils/package.nix
@@ -8,6 +8,7 @@
   acl,
   libuuid,
   lzo,
+  util-linux,
   zlib,
   zstd,
 }:
@@ -30,10 +31,16 @@ stdenv.mkDerivation rec {
     acl
     libuuid
     lzo
+    util-linux
     zlib
     zstd
   ];
 
+  postPatch = ''
+    substituteInPlace ubifs-utils/mount.ubifs \
+      --replace-fail "/bin/mount" "${util-linux}/bin/mount"
+  '';
+
   enableParallelBuilding = true;
 
   configureFlags = [
