From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ubi_reader: add update script
Date: Tue, 11 Feb 2025 16:05:14 +0000
Message-ID: <381211.patch.d7441a132895@nixpkgs.nixlore.dev>
In-Reply-To: <381211@nixpkgs.nixlore.dev>
References: <381211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381211/commits/d7441a1328954d8ced3902392beaaba7890709dc
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubi_reader/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ub/ubi_reader/package.nix b/pkgs/by-name/ub/ubi_reader/package.nix
index 20c3782e9062..64f5ea97c1e8 100644
--- a/pkgs/by-name/ub/ubi_reader/package.nix
+++ b/pkgs/by-name/ub/ubi_reader/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  gitUpdater,
   lib,
   python3,
 }:
@@ -23,6 +24,13 @@ python3.pkgs.buildPythonApplication rec {
   # There are no tests in the source
   doCheck = false;
 
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+      ignoredVersions = "_[a-z]+$";
+    };
+  };
+
   meta = {
     description = "Python scripts capable of extracting and analyzing the contents of UBI and UBIFS images";
     homepage = "https://github.com/onekey-sec/ubi_reader";
