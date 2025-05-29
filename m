From: "David ADLER" <david.adler@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] typo: use nix fmt
Date: Thu, 29 May 2025 05:15:50 +0000
Message-ID: <411965.patch.a9c922688958@nixpkgs.nixlore.dev>
In-Reply-To: <411965@nixpkgs.nixlore.dev>
References: <411965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411965/commits/a9c9226889580ad940eed9cc8f2d226afa7361ff
X-GitHub-Login: adavida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argyllcms/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index fa2514eef69d..230b4effb47f 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -39,12 +39,14 @@ stdenv.mkDerivation rec {
     unzip
   ];
 
-  patches = lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
-    # Build process generates files by compiling and then invoking an executable.
-    replaceVars ./jam-cross.patch {
-      emulator = stdenv.hostPlatform.emulator buildPackages;
-    }
-  ) ++ [ ./udev.patch ];
+  patches =
+    lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
+      # Build process generates files by compiling and then invoking an executable.
+      replaceVars ./jam-cross.patch {
+        emulator = stdenv.hostPlatform.emulator buildPackages;
+      }
+    )
+    ++ [ ./udev.patch ];
 
   postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     substituteInPlace Jambase \
