From: "magic_rb" <richard@brezak.sk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] `nixos/services/x11/display-managers`: handle the case when xsession wrapper is executed for a wayland session
Date: Tue, 15 Apr 2025 09:18:00 +0000
Message-ID: <398809.patch.675fb97c2ce6@nixpkgs.nixlore.dev>
In-Reply-To: <398809@nixpkgs.nixlore.dev>
References: <398809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398809/commits/675fb97c2ce6dfc96bd162e693772b33e8c38303
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LightDM is not handling this properly and doesn't distinguish X11 and Wayland
sessions properly. It will run `<xserver> <session-wrapper>` for X11 sessions
and `<session-wrapper>` for Wayland. So we must do the distinguishing in
`<session-wrapper>` for it.

Signed-off-by: magic_rb <richard@brezak.sk>
---
 .../services/x11/display-managers/default.nix | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index d4f222543119..e302669f47c5 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -88,12 +88,14 @@ let
       exec &> >(tee ~/.xsession-errors)
     ''}
 
-    # Load X defaults. This should probably be safe on wayland too.
-    ${pkgs.xrdb}/bin/xrdb -merge ${xresourcesXft}
-    if test -e ~/.Xresources; then
-        ${pkgs.xrdb}/bin/xrdb -merge ~/.Xresources
-    elif test -e ~/.Xdefaults; then
-        ${pkgs.xrdb}/bin/xrdb -merge ~/.Xdefaults
+    if [ -z "$_WAYLAND_SESSION" ] ; then
+      # Load X defaults. This should probably be safe on wayland too.
+      ${pkgs.xrdb}/bin/xrdb -merge ${xresourcesXft}
+      if test -e ~/.Xresources; then
+          ${pkgs.xrdb}/bin/xrdb -merge ~/.Xresources
+      elif test -e ~/.Xdefaults; then
+          ${pkgs.xrdb}/bin/xrdb -merge ~/.Xdefaults
+      fi
     fi
 
     # Import environment variables into the systemd user environment.
@@ -123,9 +125,11 @@ let
 
     ${fakeSession "start"}
 
-    # Allow the user to setup a custom session type.
-    if test -x ~/.xsession; then
-        eval exec ~/.xsession "$@"
+    if [ -z "$_WAYLAND_SESSION" ] ; then
+        # Allow the user to setup a custom session type.
+        if test -x ~/.xsession; then
+            eval exec ~/.xsession "$@"
+        fi
     fi
 
     if test "$1"; then
