From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nosql-workbench: lint
Date: Fri, 13 Sep 2024 09:57:47 +0000
Message-ID: <341548.patch.0957c7791835@nixpkgs.nixlore.dev>
In-Reply-To: <341548@nixpkgs.nixlore.dev>
References: <341548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341548/commits/0957c77918358adbb2f6062001d03895c77c93eb
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nosql-workbench/package.nix | 118 ++++++++++++--------
 1 file changed, 69 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/no/nosql-workbench/package.nix b/pkgs/by-name/no/nosql-workbench/package.nix
index e3d1890665a5..d2f329ca5faa 100644
--- a/pkgs/by-name/no/nosql-workbench/package.nix
+++ b/pkgs/by-name/no/nosql-workbench/package.nix
@@ -4,26 +4,29 @@
   fetchurl,
   jdk21,
   stdenv,
-  _7zz
+  _7zz,
 }:
 let
   pname = "nosql-workbench";
   version = "3.11.0";
 
-  src = fetchurl {
-    x86_64-darwin = {
-      url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-mac-x64-${version}.dmg";
-      hash = "sha256-KM3aDDsQGZwUKU/or0eOoP8okAOPH7q8KL46RwfqhzM=";
-    };
-    aarch64-darwin = {
-      url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-mac-arm64-${version}.dmg";
-      hash = "sha256-LzHiCMrDOWDuMNkkojLgKn+UG7x76wSAz0BapyWkAzU=";
-    };
-    x86_64-linux = {
-      url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-linux-${version}.AppImage";
-      hash = "sha256-cDOSbhAEFBHvAluxTxqVpva1GJSlFhiozzRfuM4MK5c=";
-    };
-  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+  src =
+    fetchurl
+      {
+        x86_64-darwin = {
+          url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-mac-x64-${version}.dmg";
+          hash = "sha256-KM3aDDsQGZwUKU/or0eOoP8okAOPH7q8KL46RwfqhzM=";
+        };
+        aarch64-darwin = {
+          url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-mac-arm64-${version}.dmg";
+          hash = "sha256-LzHiCMrDOWDuMNkkojLgKn+UG7x76wSAz0BapyWkAzU=";
+        };
+        x86_64-linux = {
+          url = "https://s3.amazonaws.com/nosql-workbench/NoSQL%20Workbench-linux-${version}.AppImage";
+          hash = "sha256-cDOSbhAEFBHvAluxTxqVpva1GJSlFhiozzRfuM4MK5c=";
+        };
+      }
+      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
 
   meta = {
     description = "Visual tool that provides data modeling, data visualization, and query development features to help you design, create, query, and manage DynamoDB tables";
@@ -31,49 +34,66 @@ let
     changelog = "https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/WorkbenchDocumentHistory.html";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ DataHearth ];
-    platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ];
+    platforms = [
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
   };
 in
-if stdenv.isDarwin then stdenv.mkDerivation {
-  inherit pname version src meta;
+if stdenv.isDarwin then
+  stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
 
-  sourceRoot = ".";
+    sourceRoot = ".";
 
-  # DMG file is using APFS which is unsupported by "undmg".
-  # Instead, use "7zz" to extract the contents.
-  # "undmg" issue: https://github.com/matthewbauer/undmg/issues/4
-  nativeBuildInputs = [ _7zz ];
+    # DMG file is using APFS which is unsupported by "undmg".
+    # Instead, use "7zz" to extract the contents.
+    # "undmg" issue: https://github.com/matthewbauer/undmg/issues/4
+    nativeBuildInputs = [ _7zz ];
 
-  buildInputs = [ jdk21 ];
+    buildInputs = [ jdk21 ];
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    mkdir -p "$out/Applications"
-    mv NoSQL\ Workbench.app $out/Applications/
+      mkdir -p "$out/Applications"
+      mv NoSQL\ Workbench.app $out/Applications/
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    '';
 
-} else appimageTools.wrapType2 {
-  inherit pname version src meta;
+  }
+else
+  appimageTools.wrapType2 {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
 
-  extraPkgs = pkgs: [
-    # Required to run DynamoDB locally
-    pkgs.jdk21
-  ];
+    extraPkgs = pkgs: [
+      # Required to run DynamoDB locally
+      pkgs.jdk21
+    ];
 
-  extraInstallCommands = let
-    appimageContents = appimageTools.extract {
-      inherit pname version src;
-    };
-  in ''
-    # Install XDG Desktop file and its icon
-    install -Dm444 ${appimageContents}/nosql-workbench.desktop -t $out/share/applications
-    install -Dm444 ${appimageContents}/nosql-workbench.png -t $out/share/pixmaps
+    extraInstallCommands =
+      let
+        appimageContents = appimageTools.extract { inherit pname version src; };
+      in
+      ''
+        # Install XDG Desktop file and its icon
+        install -Dm444 ${appimageContents}/nosql-workbench.desktop -t $out/share/applications
+        install -Dm444 ${appimageContents}/nosql-workbench.png -t $out/share/pixmaps
 
-    # Replace wrong exec statement in XDG Desktop file
-    substituteInPlace $out/share/applications/nosql-workbench.desktop \
-        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=nosql-workbench'
-  '';
-}
+        # Replace wrong exec statement in XDG Desktop file
+        substituteInPlace $out/share/applications/nosql-workbench.desktop \
+            --replace 'Exec=AppRun --no-sandbox %U' 'Exec=nosql-workbench'
+      '';
+  }
