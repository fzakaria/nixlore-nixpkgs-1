From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gdevelop: add desktop shortcut
Date: Fri, 14 Mar 2025 17:37:59 +0000
Message-ID: <389875.patch.eab06ed1593a@nixpkgs.nixlore.dev>
In-Reply-To: <389875@nixpkgs.nixlore.dev>
References: <389875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389875/commits/eab06ed1593a7f19cded45c4f7413b7e3cf1c144
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdevelop/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
index c1279c0eb02b..ad750b589e11 100644
--- a/pkgs/by-name/gd/gdevelop/package.nix
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -16,15 +16,24 @@ let
       }
     else
       throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
-
-  appimageContents = appimageTools.extractType2 { inherit pname src; };
-
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+    postExtract = ''
+      substituteInPlace $out/gdevelop.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+    '';
+  };
   dontPatchELF = true;
-
 in
 appimageTools.wrapType2 {
   inherit pname version src;
 
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    cp ${appimageContents}/gdevelop.desktop $out/share/applications
+    mkdir -p $out/share/icons
+    cp -r ${appimageContents}/usr/share/icons/hicolor $out/share/icons
+  '';
+
   meta = {
     description = "Graphical Game Development Studio";
     homepage = "https://gdevelop.io/";
@@ -32,7 +41,7 @@ appimageTools.wrapType2 {
     license = lib.licenses.mit;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ tombert ];
+    mainProgram = pname;
     platforms = [ "x86_64-linux" ];
   };
-
 }
