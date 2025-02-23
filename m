From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.btrfsutil: fix build
Date: Sun, 23 Feb 2025 19:07:03 +0000
Message-ID: <384585.patch.7a99626cabd4@nixpkgs.nixlore.dev>
In-Reply-To: <384585@nixpkgs.nixlore.dev>
References: <384585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384585/commits/7a99626cabd49f7718dd42dab831176f93d93fcf
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/btrfsutil/default.nix      | 25 +++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/btrfsutil/default.nix b/pkgs/development/python-modules/btrfsutil/default.nix
index 8638ea25a6e8..e5dcabfecb2d 100644
--- a/pkgs/development/python-modules/btrfsutil/default.nix
+++ b/pkgs/development/python-modules/btrfsutil/default.nix
@@ -2,15 +2,36 @@
   lib,
   buildPythonPackage,
   btrfs-progs,
+  autoreconfHook,
+  pkg-config,
+  e2fsprogs,
+  libuuid,
+  zlib,
 }:
 buildPythonPackage {
   pname = "btrfsutil";
   inherit (btrfs-progs) version src;
   format = "setuptools";
 
-  buildInputs = [ btrfs-progs ];
+  buildInputs = [
+    btrfs-progs
+    e2fsprogs
+    libuuid
+    zlib
+  ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
 
-  preConfigure = ''
+  configureFlags = [
+    "--disable-documentation"
+    "--disable-zstd"
+    "--disable-lzo"
+    "--disable-libudev"
+  ];
+
+  preBuild = ''
     cd libbtrfsutil/python
   '';
 
