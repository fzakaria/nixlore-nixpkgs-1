From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-packages: Add firstAvailableOnHost function
Date: Mon, 15 Apr 2024 15:47:15 +0000
Message-ID: <304316.patch.467c84f1105f@nixpkgs.nixlore.dev>
In-Reply-To: <304316@nixpkgs.nixlore.dev>
References: <304316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304316/commits/467c84f1105fb0063f647b553ea4ec397729085d
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firstAvailableOnHost function aids in producing top-level
derivations where not all host platforms are supported by the same
derivation within nixpkgs. In practice, the derivations are the same,
but they must be built differently depending on the host.

It is conceptually the same as a top-level if-statement choosing between
two derivations, but it supports any number of possible variants of the
derivation and it merges the platforms together. This is a key advantage
-- no matter what host the derivation is evaluated on, the list of
platforms supported will be complete.
---
 pkgs/top-level/all-packages.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdbd40af2b98..89eef74a4abb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15497,6 +15497,7 @@ with pkgs;
 
   fasmg = callPackage ../development/compilers/fasmg { };
 
+  # candidate
   fbc = if stdenv.hostPlatform.isDarwin then
     callPackage ../development/compilers/fbc/mac-bin.nix { }
   else
@@ -18084,11 +18085,23 @@ with pkgs;
     electron_29-bin
     electron_30-bin;
 
+  # Use the first package available on the current host platform
+  # and merge all meta.platforms in the resulting derivation.
+  firstAvailableOnHost = packages:
+    let platforms = lib.unique (lib.concatMap (p: p.meta.platforms) packages);
+    in let firstAvailable =
+         lib.findFirst (lib.meta.availableOn stdenv.hostPlatform)
+                       (let p = lib.head packages;
+                            name = p.pname or p.name;
+                        in (throw "${name} not supported on ${stdenv.hostPlatform.system}"))
+                       packages;
+       in lib.recursiveUpdate firstAvailable { meta.platforms = platforms; };
+
   electron_24 = electron_24-bin;
-  electron_27 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_27 then electron-source.electron_27 else electron_27-bin;
-  electron_28 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_28 then electron-source.electron_28 else electron_28-bin;
-  electron_29 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_29 then electron-source.electron_29 else electron_29-bin;
-  electron_30 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_30 then electron-source.electron_30 else electron_30-bin;
+  electron_27 = firstAvailableOnHost [ electron-source.electron_27 electron_27-bin ];
+  electron_28 = firstAvailableOnHost [ electron-source.electron_28 electron_28-bin ];
+  electron_29 = firstAvailableOnHost [ electron-source.electron_29 electron_29-bin ];
+  electron_30 = firstAvailableOnHost [ electron-source.electron_30 electron_30-bin ];
   electron = electron_29;
   electron-bin = electron_29-bin;
 
@@ -21622,6 +21635,7 @@ with pkgs;
 
   ip2location-c = callPackage ../development/libraries/ip2location-c { };
 
+  # candidate
   irrlicht = if !stdenv.isDarwin then
     callPackage ../development/libraries/irrlicht { }
   else callPackage ../development/libraries/irrlicht/mac.nix {
