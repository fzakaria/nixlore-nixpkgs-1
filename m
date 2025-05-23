From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] pkgs/top-level/all-packages.nix: add rtlibCross & rtlibCrossChooser
Date: Fri, 23 May 2025 06:52:57 +0000
Message-ID: <410056.patch.8aa9ba79c4fa@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056/commits/8aa9ba79c4fa057864cc16ab83def629af52bed5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5c4059cf48b..863a571655fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8241,6 +8241,34 @@ with pkgs;
           "libgcc_s"
       );
 
+  rtlibCrossChooser =
+    name:
+    if name == null then
+      null
+    else if name == "compiler-rt" then
+      llvmPackages.compiler-rt
+    else if name == "libgcc" then
+      libgcc
+    else
+      throw "Unknown rtlib ${name}";
+
+  rtlibCross =
+    if stdenv.targetPlatform == stdenv.buildPlatform then
+      null
+    else
+      # TODO: use rtlib when https://github.com/NixOS/nixpkgs/pull/365057 is merged
+      rtlibCrossChooser (
+        if
+          stdenv.targetPlatform.useLLVM
+          || (stdenv.targetPlatform.useArocc or false)
+          || (stdenv.targetPlatform.useZig or false)
+          || (stdenv.targetPlatform.isDarwin)
+        then
+          "compiler-rt"
+        else
+          "libgcc"
+      );
+
   # We can choose:
   libcCrossChooser =
     name:
