From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gdlv: Update 1.10.0 -> 1.12.0
Date: Tue, 03 Sep 2024 18:37:44 +0000
Message-ID: <339313.patch.251fcfba6155@nixpkgs.nixlore.dev>
In-Reply-To: <339313@nixpkgs.nixlore.dev>
References: <339313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339313/commits/251fcfba615529b2946e17fd1e68746f5245b74e
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2024-03-04 / Version 1.12

    Function names in the stacktrace window is shortened by default
    Add next-instruction command
    Make the text in the variables window selectable
    Miscellaneous bug fixes

2023-09-24 / Version 1.11

    Better display of suspended breakpoints
    Add libraries command
    When printing a channel also print a list of goroutines waiting on it
---
 pkgs/by-name/gd/gdlv/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gd/gdlv/package.nix b/pkgs/by-name/gd/gdlv/package.nix
index 7fdd6c7f796b..27628ae34d6b 100644
--- a/pkgs/by-name/gd/gdlv/package.nix
+++ b/pkgs/by-name/gd/gdlv/package.nix
@@ -10,25 +10,24 @@
 }:
 buildGoModule rec {
   pname = "gdlv";
-  version = "1.10.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "aarzilli";
     repo = "gdlv";
     rev = "v${version}";
-    hash = "sha256-OPsQOFwV6jIX4ZOVwJmpTeQUr/zkfkqCr86HmPhYarI=";
+    hash = "sha256-6NU7bhURdXM4EjVnsXVf9XFOUgHyVEI0kr15q9OnUTQ=";
   };
 
+  vendorHash = null;
+  subPackages = ".";
+
   preBuild =
     lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0")
       ''
         export MACOSX_DEPLOYMENT_TARGET=10.15
       '';
 
-  vendorHash = null;
-
-  subPackages = ".";
-
   buildInputs = lib.optionals stdenv.isDarwin [
     AppKit
     CoreGraphics
