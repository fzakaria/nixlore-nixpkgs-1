From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/29] fsautocomplete: format with nixfmt
Date: Mon, 25 Nov 2024 16:14:58 +0000
Message-ID: <359035.patch.b3c670835a67@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/b3c670835a67ba06086fd0de7fa6d17b4610010f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 06ac81f61c82ffa40d14ab48fe560bf7602033b4)
---
 pkgs/by-name/fs/fsautocomplete/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
index 3ff029699e5f..3452859e291c 100644
--- a/pkgs/by-name/fs/fsautocomplete/package.nix
+++ b/pkgs/by-name/fs/fsautocomplete/package.nix
@@ -1,4 +1,10 @@
-{ lib, buildDotnetModule, fetchFromGitHub, fetchpatch, dotnetCorePackages }:
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitHub,
+  fetchpatch,
+  dotnetCorePackages,
+}:
 
 buildDotnetModule rec {
   pname = "fsautocomplete";
@@ -27,7 +33,13 @@ buildDotnetModule rec {
       --replace TargetFrameworks TargetFramework \
   '';
 
-  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0 ];
+  dotnet-sdk =
+    with dotnetCorePackages;
+    combinePackages [
+      sdk_6_0
+      sdk_7_0
+      sdk_8_0
+    ];
   dotnet-runtime = dotnetCorePackages.sdk_8_0;
 
   projectFile = "src/FsAutoComplete/FsAutoComplete.fsproj";
@@ -42,6 +54,9 @@ buildDotnetModule rec {
     changelog = "https://github.com/fsharp/FsAutoComplete/releases/tag/v${version}";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ gbtb mdarocha ];
+    maintainers = with maintainers; [
+      gbtb
+      mdarocha
+    ];
   };
 }
