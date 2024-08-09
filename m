From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkosi: add missing su dependency
Date: Fri, 09 Aug 2024 08:28:37 +0000
Message-ID: <333394.patch.ffb8e33f0bb7@nixpkgs.nixlore.dev>
In-Reply-To: <333394@nixpkgs.nixlore.dev>
References: <333394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333394/commits/ffb8e33f0bb786e8b94db2567338339f38608a78
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/mkosi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index 4514280f7757..e9bda1767985 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -12,6 +12,7 @@
 , bash
 , coreutils
 , btrfs-progs
+, su
 
   # Python packages
 , setuptools
@@ -83,6 +84,7 @@ buildPythonApplication rec {
     cpio
     gnutar
     kmod
+    su
     systemdForMkosi
     util-linux
   ] ++ lib.optional withQemu [
