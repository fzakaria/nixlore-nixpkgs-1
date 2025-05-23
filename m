From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] pkgs/top-level/all-packages.nix: add unwinderlibCross & unwinderlibCrossChooser
Date: Fri, 23 May 2025 06:52:56 +0000
Message-ID: <410056.patch.53e6116722a5@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056/commits/53e6116722a599cc2e080da10898242da04eebe5
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 113ff779dd60..a5c4059cf48b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8210,6 +8210,37 @@ with pkgs;
           "libstdcxx"
       );
 
+  unwinderlibCrossChooser =
+    name:
+    if name == null then
+      null
+    else if name == "libunwind" then
+      llvmPackages.libunwind
+    else if name == "libunwind-system" then
+      darwin.libunwind
+    else if name == "libgcc_s" then
+      libgcc
+    else
+      throw "Unknown unwinderlib ${name}";
+
+  unwinderlibCross =
+    if stdenv.targetPlatform == stdenv.buildPlatform then
+      null
+    else
+      # TODO: use unwinderlib when https://github.com/NixOS/nixpkgs/pull/365057 is merged
+      unwinderlibCrossChooser (
+        if
+          stdenv.targetPlatform.useLLVM
+          || (stdenv.targetPlatform.useArocc or false)
+          || (stdenv.targetPlatform.useZig or false)
+        then
+          "libunwind"
+        else if stdenv.targetPlatform.isDarwin then
+          "libunwind-system"
+        else
+          "libgcc_s"
+      );
+
   # We can choose:
   libcCrossChooser =
     name:
