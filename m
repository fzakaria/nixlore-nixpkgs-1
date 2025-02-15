From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plausible: 2.1.4 -> 2.1.5
Date: Sat, 15 Feb 2025 15:44:37 +0000
Message-ID: <382345.patch.106f5e5f86bd@nixpkgs.nixlore.dev>
In-Reply-To: <382345@nixpkgs.nixlore.dev>
References: <382345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382345/commits/106f5e5f86bdc17875fddbfa37939f948ba24832
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/default.nix | 39 +++++++++++----------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
index 64e8e0ccb6d8..aa5ab0595910 100644
--- a/pkgs/servers/web-apps/plausible/default.nix
+++ b/pkgs/servers/web-apps/plausible/default.nix
@@ -17,14 +17,14 @@
 
 let
   pname = "plausible";
-  version = "2.1.4";
+  version = "2.1.5";
   mixEnv = "ce";
 
   src = fetchFromGitHub {
     owner = "plausible";
     repo = "analytics";
     rev = "v${version}";
-    hash = "sha256-wV2zzRKJM5pQ06pF8vt1ieFqv6s3HvCzNT5Hed29Owk=";
+    hash = "sha256-4gwK/AxzhsU0vgvKgIXrOyQLCgZMeZyKjj7PWbUmJ+8=";
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/assets/package-lock.json
       sed -ie '
@@ -75,7 +75,7 @@ let
       src
       mixEnv
       ;
-    hash = "sha256-N6cYlYwNss2FPYcljANJYbXobmLFauZ64F7Sf/+7Ctg=";
+    hash = "sha256-edQ8byeV0WUaYDYMnmrstC6L2jztidR/JikGZLpX3WE=";
   };
 
   mjmlNif = rustPlatform.buildRustPackage {
@@ -92,21 +92,24 @@ let
     };
   };
 
-  patchedMixFodDeps = runCommand mixFodDeps.name {
-    inherit (mixFodDeps) hash;
-  } ''
-    mkdir $out
-    cp -r --no-preserve=mode ${mixFodDeps}/. $out
-
-    mkdir -p $out/mjml/priv/native
-    for lib in ${mjmlNif}/lib/*
-    do
-      # normalies suffix to .so, otherswise build would fail on darwin
-      file=''${lib##*/}
-      base=''${file%.*}
-      ln -s "$lib" $out/mjml/priv/native/$base.so
-    done
-  '';
+  patchedMixFodDeps =
+    runCommand mixFodDeps.name
+      {
+        inherit (mixFodDeps) hash;
+      }
+      ''
+        mkdir $out
+        cp -r --no-preserve=mode ${mixFodDeps}/. $out
+
+        mkdir -p $out/mjml/priv/native
+        for lib in ${mjmlNif}/lib/*
+        do
+          # normalies suffix to .so, otherswise build would fail on darwin
+          file=''${lib##*/}
+          base=''${file%.*}
+          ln -s "$lib" $out/mjml/priv/native/$base.so
+        done
+      '';
 
 in
 beamPackages.mixRelease rec {
