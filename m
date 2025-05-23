From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] pkgs/top-level/all-packages.nix: make bintools-unwrapped into bintoolsChooser
Date: Fri, 23 May 2025 06:52:59 +0000
Message-ID: <410056.patch.52f7c7e373e2@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056/commits/52f7c7e373e2b48d2314958aa297dc9a7cc2eeb3
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a55e8f024c3..c567b9710f96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7025,20 +7025,24 @@ with pkgs;
   #
   # In other words, try to only use this in wrappers, and only use those
   # wrappers from the next stage.
-  bintools-unwrapped =
-    let
-      inherit (stdenv.targetPlatform) linker;
-    in
-    if linker == "lld" then
+
+  bintoolsChooser =
+    name:
+    if name == null then
+      null
+    else if name == "lld" then
       llvmPackages.bintools-unwrapped
-    else if linker == "cctools" then
+    else if name == "cctools" then
       darwin.binutils-unwrapped
-    else if linker == "bfd" then
+    else if name == "bfd" then
       binutils-unwrapped
-    else if linker == "gold" then
+    else if name == "gold" then
       binutils-unwrapped.override { enableGoldDefault = true; }
     else
-      null;
+      throw "Unknown linker/bintools ${name}";
+
+  bintools-unwrapped = bintoolsChooser stdenv.targetPlatform.linker;
+
   bintoolsNoLibc = wrapBintoolsWith {
     bintools = bintools-unwrapped;
     libc = preLibcCrossHeaders;
