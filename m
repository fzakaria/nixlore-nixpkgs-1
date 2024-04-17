From: "pearl" <pearl@rrr.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: fix compose-android-packages on non-x86_64 environments
Date: Wed, 17 Apr 2024 04:09:24 +0000
Message-ID: <304716.patch.0e2402e2883c@nixpkgs.nixlore.dev>
In-Reply-To: <304716@nixpkgs.nixlore.dev>
References: <304716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304716/commits/0e2402e2883c577a60b9e944aa9ab328eb71ae43
X-GitHub-Login: asyncmeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has always been possible, however the nix package previously checked against stdenv.system with only x86_64 architectures used.
---
 .../mobile/androidenv/compose-android-packages.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index a0ab34cef33c..817fd4247633 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -27,8 +27,8 @@
 
 let
   # Determine the Android os identifier from Nix's system identifier
-  os = if stdenv.system == "x86_64-linux" then "linux"
-    else if stdenv.system == "x86_64-darwin" then "macosx"
+  os = if stdenv.isLinux then "linux"
+    else if stdenv.isDarwin then "macosx"
     else throw "No Android SDK tarballs are available for system architecture: ${stdenv.system}";
 
   # Uses mkrepo.rb to create a repo spec.
