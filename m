From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lomiri.suru-icon-theme: Undo symlinks that break Lomiri startup
Date: Fri, 09 May 2025 04:42:53 +0000
Message-ID: <405473.patch.3387c90d1077@nixpkgs.nixlore.dev>
In-Reply-To: <405473@nixpkgs.nixlore.dev>
References: <405473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405473/commits/3387c90d107703ad0f3931f2055464caba7fe128
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is prolly due to an issue on our end, maybe in theme loading.
Deleting the new symlinks for now, not great but better than indefinitely blocking theme updates.
---
 pkgs/desktops/lomiri/data/suru-icon-theme/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/desktops/lomiri/data/suru-icon-theme/default.nix b/pkgs/desktops/lomiri/data/suru-icon-theme/default.nix
index a50d2652f93c..94357423aee2 100644
--- a/pkgs/desktops/lomiri/data/suru-icon-theme/default.nix
+++ b/pkgs/desktops/lomiri/data/suru-icon-theme/default.nix
@@ -19,6 +19,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-6MyZTRcfCpiCXzwrwNiBP6J4L4oFbFtoymhke13tLy0=";
   };
 
+  # Commit 79763fa4ff701d1d89d7362c37c65b2a3cbdf543 introduced abunch of symlinks for Lomiri apps' icons to files from this theme.
+  # This seems to have broken Lomiri, as it now gets stuck during startup (presumably?) trying to resolve the icons of these apps in the sidebar.
+  # Can't apply a revert of the commit because patch refuses to touch symlinks.
+  postPatch = ''
+    for app in dekko2 lomiri-{addressbook,calculator,calendar,camera,clock,dialer,docviewer,gallery,mediaplayer,messaging,music,notes,terminal,weather}-app lomiri-system-settings lomiri-online-accounts-{facebook,flickr,google,owncloud,twitter,ubuntuones,yahoo}; do
+      find suru/apps -name "$app".png -exec rm -v {} \;
+      find suru/apps -name "$app"-symbolic.svg -exec rm -v {} \;
+    done
+  '';
+
   strictDeps = true;
 
   nativeBuildInputs = [
