From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.qt6gtk2
Date: Sat, 19 Apr 2025 04:36:23 +0000
Message-ID: <399907.c2816524142@nixpkgs.nixlore.dev>
In-Reply-To: <399907@nixpkgs.nixlore.dev>
References: <399907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399907#issuecomment-2816524142
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This repo appears to have moved to https://www.opencode.net/trialuser/qt6gtk2, which has a more up-to-date version which builds successfully.

```diff
diff --git a/pkgs/tools/misc/qt6gtk2/default.nix b/pkgs/tools/misc/qt6gtk2/default.nix
index 300274bb82..9090cd33f5 100644
--- a/pkgs/tools/misc/qt6gtk2/default.nix
+++ b/pkgs/tools/misc/qt6gtk2/default.nix
@@ -1,5 +1,5 @@
 {
-  fetchFromGitHub,
+  fetchFromGitLab,
   lib,
   stdenv,
   gtk2,
@@ -11,13 +11,14 @@

 stdenv.mkDerivation {
   pname = "qt6gtk2";
-  version = "0.2-unstable-2024-08-14";
+  version = "0.5-unstable-2025-03-04";

-  src = fetchFromGitHub {
-    owner = "trialuser02";
+  src = fetchFromGitLab {
+    domain = "opencode.net";
+    owner = "trialuser";
     repo = "qt6gtk2";
-    rev = "b574ba5b59edf5ce220ca304e1d07d75c94d03a2";
-    hash = "sha256-2NzUmcNJBDUJqcBUF4yRO/mDqDf1Up1k9cuMxVUqe60=";
+    rev = "d7c14bec2c7a3d2a37cde60ec059fc0ed4efee67";
+    hash = "sha256-6xD0lBiGWC3PXFyM2JW16/sDwicw4kWSCnjnNwUT4PI=";
   };

   buildInputs = [
```
