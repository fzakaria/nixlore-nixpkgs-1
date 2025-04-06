From: "j-pap" <205946337+j-pap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] framework-plymouth: add runHooks to buildPhase
Date: Sun, 06 Apr 2025 04:57:44 +0000
Message-ID: <396483.patch.7ab29bab9528@nixpkgs.nixlore.dev>
In-Reply-To: <396483@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483/commits/7ab29bab95283500adce2a32cfeeec9f6b8b522a
X-GitHub-Login: j-pap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-plymouth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/framework-plymouth/package.nix b/pkgs/by-name/fr/framework-plymouth/package.nix
index eb502654ac67..ba74708cafcd 100644
--- a/pkgs/by-name/fr/framework-plymouth/package.nix
+++ b/pkgs/by-name/fr/framework-plymouth/package.nix
@@ -22,6 +22,7 @@ stdenvNoCC.mkDerivation {
   ];
 
   buildPhase = ''
+    runHook preBuild
     for image in throbber*.png; do
       [[ -e "$image" ]] || break
       magick "$image" -resize 25% "$image";
@@ -36,15 +37,14 @@ stdenvNoCC.mkDerivation {
       31s/^/UseFirmwareBackground=true\n/  # display uefi logo @ shutdown
       34s/^/UseFirmwareBackground=true\n/  # display uefi logo @ reboot
     }' framework.plymouth
+    runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-
     mkdir -p "$out"/share/plymouth/themes/framework
     cp * "$out"/share/plymouth/themes/framework
     sed -i "s@/usr/@$out/@" "$out"/share/plymouth/themes/framework/framework.plymouth
-
     runHook postInstall
   '';
 
