From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: unstable-2022-09-07 -> 3.52.1-unstable-2024-07-05
Date: Mon, 05 Aug 2024 08:33:38 +0000
Message-ID: <332427.patch.391a2d4bfd3e@nixpkgs.nixlore.dev>
In-Reply-To: <332427@nixpkgs.nixlore.dev>
References: <332427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332427/commits/391a2d4bfd3ebf677c7547ee0440c3df852ad2d9
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/edl/default.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/embedded/edl/default.nix b/pkgs/development/embedded/edl/default.nix
index 23fbc7310ce0..0dfde4a117cb 100644
--- a/pkgs/development/embedded/edl/default.nix
+++ b/pkgs/development/embedded/edl/default.nix
@@ -1,15 +1,21 @@
-{ lib, stdenv, fetchFromGitHub, python3Packages }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  unstableGitUpdater,
+}:
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "unstable-2022-09-07";
+  version = "3.52.1-unstable-2024-07-05";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "f6b94da5faa003b48d24a5f4a8f0b8495626fd5b";
+    rev = "53671740213046bcf875acd2feb1c1d07fb1605c";
     fetchSubmodules = true;
-    hash = "sha256-bxnRy+inWNArE2gUA/qDPy7NKvqBm43sbxdIaTc9N28=";
+    hash = "sha256-jm5BSnjAuqOa5oHhboruqQJ9BdsyjQic4vbwSNgIneQ=";
   };
 
   propagatedBuildInputs = with python3Packages; [
@@ -40,13 +46,17 @@ python3Packages.buildPythonPackage {
     cp $src/Drivers/51-edl.rules $out/etc/udev/rules.d/51-edl.rules
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = with lib; {
     homepage = "https://github.com/bkerler/edl";
     description = "Qualcomm EDL tool (Sahara / Firehose / Diag)";
     license = licenses.mit;
-    maintainers = with maintainers; [ lorenz ];
+    maintainers = with maintainers; [
+      lorenz
+      xddxdd
+    ];
     # Case-sensitive files in 'Loader' submodule
     broken = stdenv.isDarwin;
   };
 }
-
