From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] Use optional /usr/lib library path
Date: Fri, 13 Dec 2024 17:37:46 +0000
Message-ID: <364975.patch.998be61216c0@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/998be61216c08f1990b88e322f7c74572d775eac
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansi-cheatsheet/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
index 6e81339a863e..a6f76d8d7428 100644
--- a/pkgs/by-name/an/ansi-cheatsheet/package.nix
+++ b/pkgs/by-name/an/ansi-cheatsheet/package.nix
@@ -15,8 +15,11 @@ stdenv.mkDerivation {
   };
   buildInputs = [ zig ];
   buildPhase = ''
-    export LIBRARY_PATH=/usr/lib
-    export DYLD_LIBRARY_PATH=/usr/lib
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # On Darwin the executable needs to link to libSystem found in /usr/lib/
+      export LIBRARY_PATH=/usr/lib
+      export DYLD_LIBRARY_PATH=/usr/lib
+    ''}
     cacheDir=$(mktemp -d)
     zig build --global-cache-dir $cacheDir
   '';
