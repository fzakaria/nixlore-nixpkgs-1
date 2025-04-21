From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] crystalline: add version test
Date: Mon, 21 Apr 2025 16:44:34 +0000
Message-ID: <400558.patch.3c3ff53fbcd7@nixpkgs.nixlore.dev>
In-Reply-To: <400558@nixpkgs.nixlore.dev>
References: <400558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400558/commits/3c3ff53fbcd76d089031c9b7ec325be049ca8f7d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enabled doInstallCheck, it causes following error

```
stdenv-linux/setup: line 1763
"unary operator expected"
```
---
 .../tools/language-servers/crystalline/default.nix         | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
index da09b48bf735..dee3a3f7de2a 100644
--- a/pkgs/development/tools/language-servers/crystalline/default.nix
+++ b/pkgs/development/tools/language-servers/crystalline/default.nix
@@ -11,6 +11,8 @@
   runCommand,
   writeShellScript,
   gitUpdater,
+  testers,
+  crystalline,
 }:
 
 let
@@ -76,6 +78,11 @@ crystal.buildCrystalPackage rec {
     shardLock = runCommand "shard.lock" { inherit src; } ''
       cp $src/shard.lock $out
     '';
+
+    # Since doInstallCheck causes another test error, versionCheckHook is avoided.
+    tests.version = testers.testVersion {
+      package = crystalline;
+    };
   };
 
   meta = {
