From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lemmy-ui: properly replace the vips dependancy
Date: Sun, 21 Jul 2024 19:44:15 +0000
Message-ID: <328976.patch.efde7f61a715@nixpkgs.nixlore.dev>
In-Reply-To: <328976@nixpkgs.nixlore.dev>
References: <328976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328976/commits/efde7f61a715c94d585da9ae96beefb47533beeb
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/ui.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
index b3b267d2f722..ab103921114b 100644
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ b/pkgs/servers/web-apps/lemmy/ui.nix
@@ -2,13 +2,10 @@
 , stdenvNoCC
 , libsass
 , nodejs
-, python3
-, pkg-config
 , pnpm_9
 , fetchFromGitHub
 , nixosTests
 , vips
-, nodePackages
 }:
 
 let
@@ -60,12 +57,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   #     runHook postInstall
 
   #  '';
-    preInstall = ''
+  preInstall = ''
     mkdir $out
     cp -R ./dist $out
     cp -R ./node_modules $out
   '';
 
+  preFixup = ''
+    find $out -name libvips-cpp.so.42 -print0 | while read -d $'\0' libvips; do
+      echo replacing libvips at $libvips
+      rm $libvips
+      ln -s ${lib.getLib vips}/lib/libvips-cpp.so.42 $libvips
+    done
+  '';
+
 
   distPhase = "true";
 
