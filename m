From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] transmission_4-{qt,gtk}: install application bundle on darwin
Date: Sat, 02 Dec 2023 12:23:46 +0000
Message-ID: <271650.patch.296391033c0f@nixpkgs.nixlore.dev>
In-Reply-To: <271650@nixpkgs.nixlore.dev>
References: <271650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271650/commits/296391033c0f920bd0b349360392cb43bde03c45
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/4.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 19d32ca6e9df..2466a59fe58f 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -22,6 +22,8 @@
 , libnatpmp
 , libiconv
 , Foundation
+, libicns
+, writeDarwinBundle
   # Build options
 , enableGTK3 ? false
 , gtkmm3
@@ -94,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableGTK3 [ wrapGAppsHook ]
   ++ lib.optionals enableQt [ qt5.wrapQtAppsHook ]
+  ++ lib.optionals stdenv.isDarwin [ libicns writeDarwinBundle ]
   ;
 
   buildInputs = [
@@ -144,6 +147,13 @@ stdenv.mkDerivation (finalAttrs: {
     }
     EOF
     install -Dm0444 -t $out/share/icons ../qt/icons/transmission.svg
+  '' + lib.optionalString (stdenv.isDarwin && (enableQt || enableGTK3)) ''
+    mkdir -p $out/Applications/Transmission.app/Contents/{MacOS,Resources}
+    icnsutil \
+      -c icns \
+      -o $out/Applications/Transmission.app/Contents/Resources/AppIcon.icns \
+      ../macosx/Images/Images.xcassets/AppIcon.appiconset
+    write-darwin-bundle "$out" "Transmission" "${finalAttrs.meta.mainProgram}" "AppIcon"
   '';
 
   passthru.tests = {
