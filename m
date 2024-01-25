From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: fix compile issue, missing libstdc++.so.6
Date: Thu, 25 Jan 2024 20:32:07 +0000
Message-ID: <283844.patch.89f22cf4f773@nixpkgs.nixlore.dev>
In-Reply-To: <283844@nixpkgs.nixlore.dev>
References: <283844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283844/commits/89f22cf4f7738a98ca0216391edb42d3326a9bb6
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/esphome/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
index 4baf50a063e7..ad1a20633a12 100644
--- a/pkgs/tools/misc/esphome/default.nix
+++ b/pkgs/tools/misc/esphome/default.nix
@@ -6,6 +6,7 @@
 , platformio
 , esptool
 , git
+, stdenv
 }:
 
 let
@@ -80,6 +81,9 @@ python.pkgs.buildPythonApplication rec {
     "--prefix PATH : ${lib.makeBinPath [ platformio esptool git ]}"
     "--prefix PYTHONPATH : $PYTHONPATH" # will show better error messages
     "--set ESPHOME_USE_SUBPROCESS ''"
+    "--suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
+      stdenv.cc.cc.lib # libstdc++.so.6
+    ]}"
   ];
 
   nativeCheckInputs = with python3Packages; [
