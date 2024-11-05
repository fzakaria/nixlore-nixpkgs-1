From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fractal: fix image loading by applying glycin patch
Date: Tue, 05 Nov 2024 14:52:00 +0000
Message-ID: <353845.patch.1c99ae82d894@nixpkgs.nixlore.dev>
In-Reply-To: <353845@nixpkgs.nixlore.dev>
References: <353845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353845/commits/1c99ae82d8941072cfe20bfa453fabcef77bfabe
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/fractal/default.nix        | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
index e61d1e297f60..ba81763a8e47 100644
--- a/pkgs/applications/networking/instant-messengers/fractal/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fractal/default.nix
@@ -22,6 +22,7 @@
 , sqlite
 , xdg-desktop-portal
 , libseccomp
+, glycin-loaders
 }:
 
 stdenv.mkDerivation rec {
@@ -44,6 +45,14 @@ stdenv.mkDerivation rec {
     };
   };
 
+  # Dirty approach to add patches after cargoSetupPostUnpackHook
+  # We should eventually use a cargo vendor patch hook instead
+  preConfigure = ''
+    pushd ../$(stripHash $cargoDeps)/glycin-2.*
+      patch -p3 < ${glycin-loaders.passthru.glycinPathsPatch}
+    popd
+  '';
+
   nativeBuildInputs = [
     glib
     gtk4
@@ -77,6 +86,12 @@ stdenv.mkDerivation rec {
     gst-plugins-good
   ]);
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
+    )
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
