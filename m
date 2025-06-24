From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] morewaita-icon-theme: remove unnecessary build-related files from $out
Date: Tue, 24 Jun 2025 10:47:13 +0000
Message-ID: <419521.patch.c1519319c807@nixpkgs.nixlore.dev>
In-Reply-To: <419521@nixpkgs.nixlore.dev>
References: <419521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419521/commits/c1519319c8074c612be087ab726e9e25bfc77a59
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package currently includes files like `dump_groups.py` and
`meson.build`, that were used during the build process in upstream
but are not needed in the final installed output.
---
 pkgs/by-name/mo/morewaita-icon-theme/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/morewaita-icon-theme/package.nix b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
index 0d6206d416d5..74b7318caec5 100644
--- a/pkgs/by-name/mo/morewaita-icon-theme/package.nix
+++ b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
@@ -17,6 +17,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-18jI4hADVHC/WCmMTlA+VBuZ1jNGSxL+lO3GwWDiNoU=";
   };
 
+  postPatch = ''
+    patchShebangs install.sh
+
+    # Replace this workaround if https://github.com/somepaulo/MoreWaita/pull/339 is merged
+    substituteInPlace install.sh \
+      --replace-fail '"''${HOME}/.local/share/' '"$out/share/'
+  '';
+
   nativeBuildInputs = [
     gtk3
     xdg-utils
@@ -25,9 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -d $out/share/icons/MoreWaita
-    cp -r . $out/share/icons/MoreWaita
-    gtk-update-icon-cache -f -t $out/share/icons/MoreWaita && xdg-desktop-menu forceupdate
+    ./install.sh
 
     runHook postInstall
   '';
