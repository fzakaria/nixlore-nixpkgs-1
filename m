From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] pkgs/top-level/all-packages.nix: add cxxlibCross & cxxlibCrossChooser
Date: Fri, 23 May 2025 06:52:55 +0000
Message-ID: <410056.patch.f35606d44696@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056/commits/f35606d44696e2ee9b1e8a9b10b26f1a42b4635c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3155029ea208..113ff779dd60 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8181,6 +8181,35 @@ with pkgs;
     else
       null;
 
+  cxxlibCrossChooser =
+    name:
+    if name == null then
+      null
+    else if name == "libcxx" then
+      llvmPackages.libcxx
+    else if name == "libstdcxx" then
+      # TODO: split libstdcxx out of gcc
+      null
+    else
+      throw "Unknown libc ${name}";
+
+  cxxlibCross =
+    if stdenv.targetPlatform == stdenv.buildPlatform then
+      null
+    else
+      # TODO: use cxxlib when https://github.com/NixOS/nixpkgs/pull/365057 is merged
+      cxxlibCrossChooser (
+        if
+          stdenv.targetPlatform.useLLVM
+          || (stdenv.targetPlatform.useArocc or false)
+          || (stdenv.targetPlatform.useZig or false)
+          || stdenv.targetPlatform.isDarwin
+        then
+          "libcxx"
+        else
+          "libstdcxx"
+      );
+
   # We can choose:
   libcCrossChooser =
     name:
