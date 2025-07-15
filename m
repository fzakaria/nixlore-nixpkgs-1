From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] xorg.xvfb: restore GLX/DRI support
Date: Tue, 15 Jul 2025 10:59:18 +0000
Message-ID: <425387.patch.bf3555dd3fee@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/bf3555dd3feea0ad092217370e4db0dd6c9e6253
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have chopped Mesa up enough now that this is no longer
an issue, and some applications REALLY want to do GLX in tests,
(s/o vtk) so let them.
---
 pkgs/servers/x11/xorg/overrides.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index e324f91246d2..27f43ff4074d 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -1157,8 +1157,7 @@ self: super:
   );
 
   # xvfb is used by a bunch of things to run tests
-  # and doesn't support hardware accelerated rendering
-  # so remove it from the rebuild heavy path for mesa
+  # so try to reduce its reverse closure
   xvfb = super.xorgserver.overrideAttrs (old: {
     configureFlags =
       [
@@ -1166,11 +1165,6 @@ self: super:
         "--disable-xorg"
         "--disable-xquartz"
         "--disable-xwayland"
-        "--disable-glamor"
-        "--disable-glx"
-        "--disable-dri"
-        "--disable-dri2"
-        "--disable-dri3"
         "--with-xkb-bin-directory=${xorg.xkbcomp}/bin"
         "--with-xkb-path=${xorg.xkeyboardconfig}/share/X11/xkb"
         "--with-xkb-output=$out/share/X11/xkb/compiled"
@@ -1180,10 +1174,15 @@ self: super:
       ];
 
     buildInputs = old.buildInputs ++ [
+      dri-pkgconfig-stub
+      libdrm
+      libGL
+      mesa-gl-headers
       xorg.pixman
       xorg.libXfont2
       xorg.xtrans
       xorg.libxcvt
+      xorg.libxshmfence
     ];
   });
 
