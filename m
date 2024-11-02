From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] lightdm-gtk-greeter: Backport xfce-wayland_badge-symbolic icon
Date: Sat, 02 Nov 2024 03:23:43 +0000
Message-ID: <353048.patch.270c3f105867@nixpkgs.nixlore.dev>
In-Reply-To: <353048@nixpkgs.nixlore.dev>
References: <353048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353048/commits/270c3f105867aff900777dfa5d3b31ad5b23407c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The session should be shown as a Xfce session :-)
---
 pkgs/applications/display-managers/lightdm/gtk-greeter.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/display-managers/lightdm/gtk-greeter.nix b/pkgs/applications/display-managers/lightdm/gtk-greeter.nix
index 8bf003d37194..77e26c1777f5 100644
--- a/pkgs/applications/display-managers/lightdm/gtk-greeter.nix
+++ b/pkgs/applications/display-managers/lightdm/gtk-greeter.nix
@@ -45,6 +45,11 @@ stdenv.mkDerivation rec {
     "--sbindir=${placeholder "out"}/bin" # for wrapGAppsHook3 to wrap automatically
   ];
 
+  postPatch = ''
+    # https://github.com/Xubuntu/lightdm-gtk-greeter/pull/178
+    cp data/badges/xfce{,-wayland}_badge-symbolic.svg
+  '';
+
   preConfigure = ''
     configureFlagsArray+=( --enable-at-spi-command="${at-spi2-core}/libexec/at-spi-bus-launcher --launch-immediately" )
   '';
