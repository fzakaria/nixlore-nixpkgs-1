From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] singularity-tools: rearrarnge the input parameters
Date: Sun, 04 Aug 2024 05:52:50 +0000
Message-ID: <332168.patch.d17eef519d60@nixpkgs.nixlore.dev>
In-Reply-To: <332168@nixpkgs.nixlore.dev>
References: <332168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332168/commits/d17eef519d601e7081be6526ca360791d670f094
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../singularity-tools/default.nix             | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index ecca857eb79d..c1dc1a00df04 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -1,17 +1,20 @@
 {
-  runCommand,
   lib,
+  # Build helpers
   stdenv,
-  storeDir ? builtins.storeDir,
-  writeScript,
-  singularity,
-  writeClosure,
-  bash,
+  runCommand,
   vmTools,
+  writeClosure,
+  writeScript,
+  # Native build inputs
+  e2fsprogs,
   gawk,
   util-linux,
+  # Build inputs
+  bash,
   runtimeShell,
-  e2fsprogs,
+  singularity,
+  storeDir ? builtins.storeDir,
 }:
 rec {
   shellScript =
@@ -44,9 +47,9 @@ rec {
       name,
       contents ? [ ],
       diskSize ? 1024,
-      runScript ? "#!${stdenv.shell}\nexec /bin/sh",
-      runAsRoot ? null,
       memSize ? 1024,
+      runAsRoot ? null,
+      runScript ? "#!${stdenv.shell}\nexec /bin/sh",
       singularity ? defaultSingularity,
     }:
     let
