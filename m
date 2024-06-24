From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] klee: add nix-update-script
Date: Mon, 24 Jun 2024 04:40:55 +0000
Message-ID: <322101.patch.faf51610f14d@nixpkgs.nixlore.dev>
In-Reply-To: <322101@nixpkgs.nixlore.dev>
References: <322101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322101/commits/faf51610f14dabf61c38fbacbb2e3311c304c230
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0513d66f10602321e83deb6bac570daa7bd69efb)
---
 pkgs/applications/science/logic/klee/default.nix     | 1 +
 pkgs/applications/science/logic/klee/klee-uclibc.nix | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
index b7f0bd74d88f..55feccf50e44 100644
--- a/pkgs/applications/science/logic/klee/default.nix
+++ b/pkgs/applications/science/logic/klee/default.nix
@@ -11,6 +11,7 @@
 , sqlite
 , gtest
 , lit
+, nix-update-script
 
 # Build KLEE in debug mode. Defaults to false.
 , debug ? false
diff --git a/pkgs/applications/science/logic/klee/klee-uclibc.nix b/pkgs/applications/science/logic/klee/klee-uclibc.nix
index b060702e5052..7d1a1bf134c3 100644
--- a/pkgs/applications/science/logic/klee/klee-uclibc.nix
+++ b/pkgs/applications/science/logic/klee/klee-uclibc.nix
@@ -6,6 +6,7 @@
 , python3
 , curl
 , which
+, nix-update-script
 , debugRuntime ? true
 , runtimeAsserts ? false
 , extraKleeuClibcConfig ? {}
@@ -89,6 +90,10 @@ llvmPackages.stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex" "v(\d\.\d)" ];
+  };
+
   meta = with lib; {
     description = "A modified version of uClibc for KLEE.";
     longDescription = ''
