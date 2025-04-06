From: "j-pap" <205946337+j-pap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] framework-plymouth: separate out buildPhase from installPhase
Date: Sun, 06 Apr 2025 04:57:43 +0000
Message-ID: <396483.patch.da648590c0e4@nixpkgs.nixlore.dev>
In-Reply-To: <396483@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483/commits/da648590c0e469c4cf156b87b4bc329c7e0ad0ed
X-GitHub-Login: j-pap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/fr/framework-plymouth/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fr/framework-plymouth/package.nix b/pkgs/by-name/fr/framework-plymouth/package.nix
index 88c024814316..eb502654ac67 100644
--- a/pkgs/by-name/fr/framework-plymouth/package.nix
+++ b/pkgs/by-name/fr/framework-plymouth/package.nix
@@ -16,19 +16,17 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-TuD+qHQ6+csK33oCYKfWRtpqH6AmYqvZkli0PtFm8+8=";
   };
 
+  sourceRoot = "source/framework";
   nativeBuildInputs = [
     imagemagick
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out"/share/plymouth/themes
-    cp -r framework/ "$out"/share/plymouth/themes
-    for image in "$out"/share/plymouth/themes/framework/throbber*.png; do
+  buildPhase = ''
+    for image in throbber*.png; do
       [[ -e "$image" ]] || break
       magick "$image" -resize 25% "$image";
     done
+
     sed -i '{
       8s/3/2/     # decrease title font size from 30 to 20
       11s/382/8/  # move dialog to .8 of screen
@@ -37,7 +35,14 @@ stdenvNoCC.mkDerivation {
       28s/^/UseFirmwareBackground=true\n/  # display uefi logo @ boot
       31s/^/UseFirmwareBackground=true\n/  # display uefi logo @ shutdown
       34s/^/UseFirmwareBackground=true\n/  # display uefi logo @ reboot
-    }' "$out"/share/plymouth/themes/framework/framework.plymouth
+    }' framework.plymouth
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"/share/plymouth/themes/framework
+    cp * "$out"/share/plymouth/themes/framework
     sed -i "s@/usr/@$out/@" "$out"/share/plymouth/themes/framework/framework.plymouth
 
     runHook postInstall
