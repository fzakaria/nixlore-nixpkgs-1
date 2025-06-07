From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aliases: move 'with self;' below let-in block, prefix 'super' with '_'
Date: Sat, 07 Jun 2025 06:02:49 +0000
Message-ID: <414658.patch.66fe92be8a0a@nixpkgs.nixlore.dev>
In-Reply-To: <414658@nixpkgs.nixlore.dev>
References: <414658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414658/commits/66fe92be8a0ad7eac6b10a58c7ba3a0ab78769d8
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes use of 'self' explicit in the let block, and communicates that 'super' should not generally be used in this file.
---
 pkgs/top-level/aliases.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e34f83d9ce72..ad3a3f833c86 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1,4 +1,4 @@
-lib: self: super:
+lib: self: _super:
 
 ### Deprecated aliases - for backward compatibility
 ### Please maintain this list in ASCIIbetical ordering.
@@ -17,8 +17,6 @@ lib: self: super:
 #   distro aliases such as:
 #     debian-package-name -> nixos-package-name
 
-with self;
-
 let
   # Removing recurseForDerivation prevents derivations of aliased attribute set
   # to appear while listing all the packages available.
@@ -46,7 +44,7 @@ let
     "${p} has been renamed to ${p3} since ${p4} is also available. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)";
 
   deprecatedPlasma5Packages = {
-    inherit (plasma5Packages)
+    inherit (self.plasma5Packages)
       akonadi
       akregator
       arianna
@@ -178,7 +176,7 @@ let
       zanshin
       ;
 
-    inherit (plasma5Packages.thirdParty)
+    inherit (self.plasma5Packages.thirdParty)
       krohnkite
       krunner-ssh
       krunner-symbols
@@ -188,7 +186,7 @@ let
       plasma-applet-virtual-desktop-bar
       ;
 
-    inherit (libsForQt5)
+    inherit (self.libsForQt5)
       sddm
       ;
   };
@@ -209,7 +207,7 @@ let
   # Make sure that we are not shadowing something from all-packages.nix.
   checkInPkgs =
     n: alias:
-    if builtins.hasAttr n super then throw "Alias ${n} is still in all-packages.nix" else alias;
+    if builtins.hasAttr n _super then throw "Alias ${n} is still in all-packages.nix" else alias;
 
   mapAliases =
     aliases:
@@ -218,6 +216,8 @@ let
     ) aliases;
 in
 
+with self;
+
 mapAliases {
   # Added 2018-07-16 preserve, reason: forceSystem should not be used directly in Nixpkgs.
   forceSystem = system: _: (import self.path { localSystem = { inherit system; }; });
