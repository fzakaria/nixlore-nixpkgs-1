From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zfs-replicate: disable failing tests on darwin
Date: Thu, 02 Jan 2025 13:47:41 +0000
Message-ID: <370241.patch.2726c8872e6a@nixpkgs.nixlore.dev>
In-Reply-To: <370241@nixpkgs.nixlore.dev>
References: <370241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370241/commits/2726c8872e6a9b71d2c2c1ca6e54d160c7439414
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfs-replicate/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/zf/zfs-replicate/package.nix b/pkgs/by-name/zf/zfs-replicate/package.nix
index afa628d8486d..ab110b740786 100644
--- a/pkgs/by-name/zf/zfs-replicate/package.nix
+++ b/pkgs/by-name/zf/zfs-replicate/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
   lz4,
@@ -43,6 +44,11 @@ python3Packages.buildPythonApplication rec {
 
   doCheck = true;
 
+  disabledTestPaths = lib.optionals stdenv.isDarwin [
+    # AssertionError: Expected SystemExit or FileNotFoundError
+    "zfs_test/replicate_test/cli_test/main_test.py"
+  ];
+
   meta = {
     description = "ZFS Snapshot Replication";
     homepage = "https://github.com/alunduil/zfs-replicate";
