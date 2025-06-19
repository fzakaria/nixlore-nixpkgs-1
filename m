From: "ivan770" <ivan@ivan770.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove "with lib;", improve updateScript, fix JS resource reproducibility
Date: Thu, 19 Jun 2025 16:40:25 +0000
Message-ID: <418193.patch.73977627c770@nixpkgs.nixlore.dev>
In-Reply-To: <418193@nixpkgs.nixlore.dev>
References: <418193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418193/commits/73977627c770db60f4804cb2ac7a76d466fb192a
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavinmq/package.nix | 49 +++++++++++++++++++++++------
 pkgs/by-name/la/lavinmq/shards.nix  |  8 ++---
 2 files changed, 44 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/la/lavinmq/package.nix b/pkgs/by-name/la/lavinmq/package.nix
index 1cce811c7f5e..673ccc3b6860 100644
--- a/pkgs/by-name/la/lavinmq/package.nix
+++ b/pkgs/by-name/la/lavinmq/package.nix
@@ -1,12 +1,16 @@
 {
   crystal,
+  crystal2nix,
+  _experimental-update-script-combinators,
   fetchFromGitHub,
   fetchurl,
   fetchzip,
   gitUpdater,
   lib,
   lz4,
+  runCommand,
   versionCheckHook,
+  writeShellScript,
 }:
 let
   # https://github.com/cloudamqp/lavinmq/blob/0dd2d59dae7f8e1cf921955fb7c8246f385592a1/Makefile#L64-L83
@@ -16,8 +20,9 @@ let
   };
 
   luxonjs = fetchurl {
-    url = "https://moment.github.io/luxon/es6/luxon.js";
-    hash = "sha256-uDdIFz4ijeBl+uMlYELYjOZW1sq/bE7tqkcDqM8JpzA=";
+    # Upstream utilizes non-reproducible URL.
+    url = "https://cdn.jsdelivr.net/npm/luxon@3.7.1/build/es6/luxon.js";
+    hash = "sha256-Empw8npRVYV9yVccXPw9lLu/B2IozEjnBiDEtmYR3PI=";
   };
 
   chartjs-adapter-luxon = fetchurl {
@@ -37,13 +42,13 @@ let
 in
 crystal.buildCrystalPackage rec {
   pname = "lavinmq";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "cloudamqp";
     repo = "lavinmq";
     tag = "v${version}";
-    hash = "sha256-eUTs0Ijub4KD5ZOVrpzRHwr4+Mw0s4EL81Si/vjpeeI=";
+    hash = "sha256-yIoc4egajF0AJUUIgDSCPddLncFPhHUa71i9GK7AJq0=";
   };
 
   buildInputs = [ lz4 ];
@@ -95,14 +100,40 @@ crystal.buildCrystalPackage rec {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
-  passthru.updateScript = gitUpdater { };
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater {
+        rev-prefix = "v";
+        ignoredVersions = "-";
+      })
+      (_experimental-update-script-combinators.copyAttrOutputToFile "lavinmq.shardLock" "./shard.lock")
+      {
+        command = [
+          (writeShellScript "update-lock" "${lib.getExe crystal2nix}; mv shards.nix $1")
+          ./.
+        ];
+        supportedFeatures = [ "silent" ];
+      }
+      {
+        command = [
+          "rm"
+          "./shard.lock"
+        ];
+        supportedFeatures = [ "silent" ];
+      }
+    ];
+
+    shardLock = runCommand "shard.lock" { } ''
+      cp ${src}/shard.lock $out
+    '';
+  };
 
-  meta = with lib; {
+  meta = {
     description = "Ultra quick message queue and streaming server";
     homepage = "https://github.com/cloudamqp/lavinmq";
-    license = licenses.asl20;
-    platforms = platforms.all;
-    maintainers = [ maintainers.ivan770 ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.ivan770 ];
     mainProgram = "lavinmq";
   };
 }
diff --git a/pkgs/by-name/la/lavinmq/shards.nix b/pkgs/by-name/la/lavinmq/shards.nix
index e98cfec4f017..c9a1123b6a47 100644
--- a/pkgs/by-name/la/lavinmq/shards.nix
+++ b/pkgs/by-name/la/lavinmq/shards.nix
@@ -6,8 +6,8 @@
   };
   amq-protocol = {
     url = "https://github.com/cloudamqp/amq-protocol.cr.git";
-    rev = "v1.1.14";
-    sha256 = "1pr5h3lxfhjmarfqpvfldn8d6425g3i56k4p4szk2jkffa0z38nz";
+    rev = "v1.1.15";
+    sha256 = "0zjwhgr1rz1kwrh8qpawqspv8qnyk3khqprhgr4h6gqgckqxkkli";
   };
   amqp-client = {
     url = "https://github.com/cloudamqp/amqp-client.cr.git";
@@ -21,8 +21,8 @@
   };
   mqtt-protocol = {
     url = "https://github.com/84codes/mqtt-protocol.cr.git";
-    rev = "e63d91bf3bdadf96cc1a88fc67908ae3e7f1aa49";
-    sha256 = "1g1yfpy5w6knqcqp90pihz23qqni05q24b7h61gs3v1ldvn41qgc";
+    rev = "36ff248ff8e9aaa749cfff3d251103e0e5f661bc";
+    sha256 = "15m0q8hxral8a37yxhh59b64fkgxkcnl95id35phj6psid6bydpm";
   };
   systemd = {
     url = "https://github.com/84codes/systemd.cr.git";
