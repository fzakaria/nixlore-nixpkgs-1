From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] flutter: Use deepClone = true for SDK repository
Date: Sun, 22 Oct 2023 18:48:34 +0000
Message-ID: <262789.patch.30170047b8e5@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789/commits/30170047b8e5155320adbaaa057bbb6ef71761c2
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 09bf098268a3..404738600e9e 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -45,7 +45,10 @@ let
           owner = "flutter";
           repo = "flutter";
           rev = version;
-          leaveDotGit = true;
+          # The Flutter SDK uses Git to obtain version information,
+          # and relies on many features that do not work with leaveDotGit alone.
+          # https://github.com/flutter/flutter/blob/master/packages/flutter_tools/lib/src/version.dart
+          deepClone = true;
           hash = flutterHash;
         };
       };
@@ -82,7 +85,7 @@ in
       x86_64-darwin = "sha256-BchKowKd6BscVuk/dXibcQzdFkW9//GDfll77mHEI4M=";
       aarch64-darwin = "sha256-9yrx09vYrOTmdqkfJI7mfh7DI1/rg67tPlf82m5+iKI=";
     };
-    flutterHash = "sha256-jFroBAlYGqcxuV/DKIvnhR11dQyPI0lm0wwhwokAoB0=";
+    flutterHash = "sha256-s6JLDNHRBq3kZjA5vZHID9DQPNn/CZT2a3C3uvV/M6g=";
     patches = flutter3Patches;
     pubspecLockFile = ./lockfiles/stable/pubspec.lock;
     vendorHash = "sha256-lsFOvvmhszBcFb9XvabpqfL2Ek4wjhmB0OrcWUOURFQ=";
