From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] darwin.developer_cmds: 79 -> 83
Date: Sun, 23 Feb 2025 15:59:04 +0000
Message-ID: <384543.patch.2ab30b0318c2@nixpkgs.nixlore.dev>
In-Reply-To: <384543@nixpkgs.nixlore.dev>
References: <384543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384543/commits/2ab30b0318c2d7e40cb21429cdd1d5720d26a4bb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `unifdefall(1)` was omitted from this package previously;
I’m not sure why.

(cherry picked from commit 51e7288bd3ac6c1969e4c6760f89ed9ffdb12c8c)
---
 .../developer_cmds/meson.build.in                    | 12 ++++++++++++
 .../apple-source-releases/developer_cmds/package.nix |  2 +-
 .../darwin/apple-source-releases/versions.json       |  4 ++--
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/meson.build.in
index 2c6b9ca720a0..ad9c49cd6d3c 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/meson.build.in
@@ -78,3 +78,15 @@ executable(
     sources : [ 'unifdef/unifdef.c' ],
 )
 install_man('unifdef/unifdef.1')
+
+install_data(
+    'unifdef/unifdefall.sh',
+    install_dir : get_option('bindir'),
+    install_mode : 'r-xr-xr-x',
+    rename : 'unifdefall',
+)
+install_symlink(
+    'unifdefall.1',
+    install_dir : get_option('mandir') / 'man1',
+    pointing_to : 'unifdef.1',
+)
diff --git a/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/package.nix
index adb16f58652c..4de6fb9938e6 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/developer_cmds/package.nix
@@ -14,7 +14,7 @@ mkAppleDerivation {
     "man"
   ];
 
-  xcodeHash = "sha256-oE1GJF/M4vXLTM7BBjezKqrMu9iTUlEKDBKgwyFqu3k=";
+  xcodeHash = "sha256-NurkF9AnPuaQ7Ev36PCknuTNV6z622yFi2bXZsow+xA=";
 
   postPatch = ''
     substituteInPlace rpcgen/rpc_main.c \
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index aba76661f6a2..df358bc6e9d2 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -36,8 +36,8 @@
     "version": "213.40.2"
   },
   "developer_cmds": {
-    "hash": "sha256-rgmmPHxlKPb84BHVs8oY99E8iGWbqEjS4B8H7+JK7NY=",
-    "version": "79"
+    "hash": "sha256-jgQUjN9zmqi0/7XpqzbRsJjZIYeMrxXT1Zf3qi7+o+8=",
+    "version": "83"
   },
   "diskdev_cmds": {
     "hash": "sha256-TebggzBS/HwEP3W2w2p+XvPDxsQtdTbtKEn9wik653Q=",
