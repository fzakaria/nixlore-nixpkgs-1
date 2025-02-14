From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwerty-fr: fix xbd support.
Date: Fri, 14 Feb 2025 09:55:35 +0000
Message-ID: <381998.patch.e9c2fbdae15e@nixpkgs.nixlore.dev>
In-Reply-To: <381998@nixpkgs.nixlore.dev>
References: <381998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381998/commits/e9c2fbdae15ebcb245122429a55674a537f6ed62
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qw/qwerty-fr/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/by-name/qw/qwerty-fr/package.nix b/pkgs/by-name/qw/qwerty-fr/package.nix
index 31728c89588e..8235bcae522c 100644
--- a/pkgs/by-name/qw/qwerty-fr/package.nix
+++ b/pkgs/by-name/qw/qwerty-fr/package.nix
@@ -2,8 +2,32 @@
   stdenvNoCC,
   fetchFromGitHub,
   lib,
+  writeText,
 }:
 
+let
+  # for issue: https://github.com/qwerty-fr/qwerty-fr/issues/49
+  rules_lst = writeText "evdev.lst" ''
+    ! layout
+      us_qwerty-fr	English (US, qwerty-fr)
+  '';
+
+  rules_xml = writeText "evdev.xml" ''
+    <?xml version="1.0" encoding="UTF-8"?>
+    <!DOCTYPE xkbConfigRegistry SYSTEM "xkb.dtd">
+    <xkbConfigRegistry version="1.1">
+      <layoutList>
+        <layout>
+          <configItem>
+            <name>us_qwerty-fr</name>
+            <shortDescription>qwerty-fr</shortDescription>
+            <description>English (US, qwerty-fr)</description>
+          </configItem>
+        </layout>
+      </layoutList>
+    </xkbConfigRegistry>
+  '';
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "qwerty-fr";
   version = "0.7.3";
@@ -16,8 +40,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/X11/xkb/symbols
     cp $src/linux/us_qwerty-fr $out/share/X11/xkb/symbols
+
+    mkdir -p $out/share/X11/xkb/rules
+    cp ${rules_lst} $out/share/X11/xkb/rules/evdev.lst
+    cp ${rules_xml} $out/share/X11/xkb/rules/evdev.xml
+    ln -sr $out/share/X11/xkb/rules/{evdev,base}.lst
+    ln -sr $out/share/X11/xkb/rules/{evdev,base}.xml
+
+    runHook postInstall
   '';
 
   meta = with lib; {
