From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zchunk: add version test
Date: Thu, 01 Aug 2024 02:59:21 +0000
Message-ID: <331432.patch.8ee5cd86fa7e@nixpkgs.nixlore.dev>
In-Reply-To: <331432@nixpkgs.nixlore.dev>
References: <331432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331432/commits/8ee5cd86fa7e9c1d6ae37918513c9238238b8625
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zc/zchunk/package.nix       | 5 +++++
 pkgs/by-name/zc/zchunk/tests/version.nix | 6 ++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/zc/zchunk/tests/version.nix

diff --git a/pkgs/by-name/zc/zchunk/package.nix b/pkgs/by-name/zc/zchunk/package.nix
index a7718cebda58..37ec2f3d53db 100644
--- a/pkgs/by-name/zc/zchunk/package.nix
+++ b/pkgs/by-name/zc/zchunk/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   argp-standalone,
+  callPackage,
   curl,
   fetchFromGitHub,
   gitUpdater,
@@ -44,6 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { };
+    tests = lib.packagesFromDirectoryRecursive {
+      inherit callPackage;
+      directory = ./tests;
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/zc/zchunk/tests/version.nix b/pkgs/by-name/zc/zchunk/tests/version.nix
new file mode 100644
index 000000000000..936faace2dd4
--- /dev/null
+++ b/pkgs/by-name/zc/zchunk/tests/version.nix
@@ -0,0 +1,6 @@
+{ testers, zchunk }:
+
+testers.testVersion {
+  package = zchunk;
+  command = "zck --version";
+}
