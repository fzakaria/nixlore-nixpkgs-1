From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] simutrans: replace paksets config with makeOverridable
Date: Wed, 01 May 2024 23:52:00 +0000
Message-ID: <308395.patch.40fb16746b02@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/40fb16746b020b8648bd4358c400cf6eae25f108
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 04e0edfbc03b..645c8773e5de 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -10,7 +10,6 @@
   bzip2,
   SDL2,
   SDL2_mixer,
-  config,
   symlinkJoin,
   makeWrapper,
   runCommand,
@@ -25,16 +24,6 @@ let
 
   fetchzip' = defaults: args: fetchzip (defaults // args);
 
-  # Choose your "paksets" of objects, images, text, music, etc.
-  paksets = config.simutrans.paksets or "pak64 pak64.japan pak128 pak128.britain pak128.german";
-
-  result = withPaks (
-    if paksets == "*" then
-      lib.attrValues pakSpec # taking all
-    else
-      map (name: pakSpec.${name}) (lib.splitString " " paksets)
-  );
-
   version = "123.0.1";
 
   src = fetchsvn {
@@ -241,6 +230,7 @@ let
         hydraPlatforms = [ ];
       };
       passthru.binaries = binaries;
+      passthru.pakSpec = pakSpec;
     };
 
   binaries = stdenv.mkDerivation {
@@ -338,4 +328,6 @@ let
     };
   };
 in
-result
+lib.makeOverridable ({ paks }: withPaks paks) {
+  paks = lib.attrValues pakSpec;
+}
