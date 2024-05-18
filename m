From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-keepassxc: fix build on darwin
Date: Sat, 18 May 2024 12:00:33 +0000
Message-ID: <312508.r2064745586@nixpkgs.nixlore.dev>
In-Reply-To: <312508@nixpkgs.nixlore.dev>
References: <312508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312508#pullrequestreview-2064745586
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i believe that using overrideSDK is the preferred method rather than trying to pin to some version.

eg:

ovrdsdk.diff
```diff
diff --git a/pkgs/applications/version-management/git-credential-keepassxc/default.nix b/pkgs/applications/version-management/git-credential-keepassxc/default.nix
index 2d3e511fcbfd..b75f025d6141 100644
--- a/pkgs/applications/version-management/git-credential-keepassxc/default.nix
+++ b/pkgs/applications/version-management/git-credential-keepassxc/default.nix
@@ -10,7 +10,11 @@
 , withAll ? false
 }:

-rustPlatform.buildRustPackage rec {
+let
+  # apply the possibly modified stdenv from all-packages.nix
+  buildRustPackage = rustPlatform.buildRustPackage.override { inherit stdenv; };
+in
+buildRustPackage rec {
   pname = "git-credential-keepassxc";
   version = "0.14.0";

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f6c9407956f..8bf0e4ee4e7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2335,6 +2335,10 @@ with pkgs;
   git-credential-1password = callPackage ../applications/version-management/git-credential-1password { };

   git-credential-keepassxc = callPackage ../applications/version-management/git-credential-keepassxc {
+    stdenv =
+      if stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11"
+      then overrideSDK stdenv "11.0"
+      else stdenv;
     inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation;
   };

```
or

ovrdsdk-alt.diff
```diff
diff --git a/pkgs/applications/version-management/git-credential-keepassxc/default.nix b/pkgs/applications/version-management/git-credential-keepassxc/default.nix
index 2d3e511fcbfd..1c75d64d39a2 100644
--- a/pkgs/applications/version-management/git-credential-keepassxc/default.nix
+++ b/pkgs/applications/version-management/git-credential-keepassxc/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, overrideSDK
 , rustPlatform
 , fetchFromGitHub
 , DiskArbitration
@@ -10,7 +11,14 @@
 , withAll ? false
 }:
 
-rustPlatform.buildRustPackage rec {
+let
+  stdenv' =
+    if stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11"
+    then overrideSDK stdenv "11.0"
+    else stdenv;
+  buildRustPackage = rustPlatform.buildRustPackage.override { stdenv = stdenv'; };
+in
+buildRustPackage rec {
   pname = "git-credential-keepassxc";
   version = "0.14.0";
 
@@ -23,7 +31,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-c2YucWs0UzyWDKWS5KebT3ps+XvWzlI0+ziJ8JX6oiQ=";
 
-  buildInputs = lib.optionals stdenv.isDarwin [ DiskArbitration Foundation ];
+  buildInputs = lib.optionals stdenv'.isDarwin [ DiskArbitration Foundation ];
 
   buildFeatures = []
     ++ lib.optional withNotification "notification"
```
