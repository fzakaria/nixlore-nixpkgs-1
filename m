From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xld: 20240511 -> 20250302
Date: Thu, 05 Jun 2025 23:18:05 +0000
Message-ID: <414373.patch.4c8285ae4808@nixpkgs.nixlore.dev>
In-Reply-To: <414373@nixpkgs.nixlore.dev>
References: <414373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414373/commits/4c8285ae4808018608ebbc1fb531686b7faadca7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xld/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xl/xld/package.nix b/pkgs/by-name/xl/xld/package.nix
index 54941de427c3..848bc312ed6e 100644
--- a/pkgs/by-name/xl/xld/package.nix
+++ b/pkgs/by-name/xl/xld/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xld";
-  version = "20240511";
+  version = "20250302";
 
   src = fetchurl {
     url = "mirror://sourceforge/xld/xld-${finalAttrs.version}.dmg";
-    hash = "sha256-8xfjAWgtSdbD8gGlkGzT8QRz7egIf4PE/rFsFEDX0+c=";
+    hash = "sha256-ADKlRw6k4yoRo1uAd+v0mGECiR+OuCdDCU8sZiGtius=";
   };
 
   buildInputs = [ undmg ];
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace CLI/xld \
-    --replace "/Applications/XLD.app" "$out/Applications/XLD.app"
+      --replace-fail "/Applications/XLD.app" "$out/Applications/XLD.app"
   '';
 
   passthru.updateScript = lib.getExe (writeShellApplication {
@@ -45,8 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       common-updater-scripts
     ];
     text = ''
-      url=$(curl --silent "https://svn.code.sf.net/p/xld/code/appcast/xld-appcast_e.xml")
-      version=$(echo "$url" | xmlstarlet sel -t -v "substring-before(substring-after(//enclosure/@url, 'version='), '&')")
+      version=$(curl --silent "https://svn.code.sf.net/p/xld/code/appcast/xld-appcast_e.xml" | xmlstarlet sel -T -t -m "//item/enclosure" -v "substring-before(substring-after(@url, 'xld-'), '.dmg')" -n)
       update-source-version xld "$version" --file=./pkgs/by-name/xl/xld/package.nix
     '';
   });
