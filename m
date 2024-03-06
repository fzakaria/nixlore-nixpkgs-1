From: "Erik Villarreal Gallardo" <erikvillarreal7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] format
Date: Wed, 06 Mar 2024 22:42:24 +0000
Message-ID: <293885.patch.b12e846f30c6@nixpkgs.nixlore.dev>
In-Reply-To: <293885@nixpkgs.nixlore.dev>
References: <293885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293885/commits/b12e846f30c66ea8a5b069b5404682ec991f0b10
X-GitHub-Login: LynxEko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/no/nosqlbooster4mongo/package.nix | 48 +++++++++++--------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/no/nosqlbooster4mongo/package.nix b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
index 932b480aa2c6..283713d982c7 100644
--- a/pkgs/by-name/no/nosqlbooster4mongo/package.nix
+++ b/pkgs/by-name/no/nosqlbooster4mongo/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   jdk21,
   stdenv,
-  _7zz
+  _7zz,
 }:
 let
   pname = "nosqlbooster4mongo";
@@ -16,31 +16,37 @@ let
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 
-in appimageTools.wrapType2 {
+in
+appimageTools.wrapType2 {
   inherit pname version src;
 
-  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [
-    # Required to run DynamoDB locally
-    pkgs.xorg.libXtst
-    pkgs.libnotify
-    pkgs.gnome2.GConf
-  ];
+  extraPkgs =
+    pkgs:
+    (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)
+    ++ [
+      # Required to run DynamoDB locally
+      pkgs.xorg.libXtst
+      pkgs.libnotify
+      pkgs.gnome2.GConf
+    ];
 
-  extraInstallCommands = let
-    appimageContents = appimageTools.extract {
-      inherit pname version src;
-    };
-  in ''
-    mkdir -p $out/share/applications $out/share/pixmaps
+  extraInstallCommands =
+    let
+      appimageContents = appimageTools.extract {
+        inherit pname version src;
+      };
+    in
+    ''
+      mkdir -p $out/share/applications $out/share/pixmaps
 
-    # Install XDG Desktop file and its icon
-    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications
-    install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps
+      # Install XDG Desktop file and its icon
+      install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications
+      install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps
 
-    # Replace wrong exec statement in XDG Desktop file
-    substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
-  '';
+      # Replace wrong exec statement in XDG Desktop file
+      substituteInPlace $out/share/applications/${pname}.desktop \
+          --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+    '';
 
   meta = {
     description = "Shell-centric GUI tool for MongoDB";
