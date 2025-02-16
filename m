From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce.thunar-vcs-plugin: Explicitly add gtk3, glib
Date: Sun, 16 Feb 2025 11:53:57 +0000
Message-ID: <382545.patch.25c1e22861da@nixpkgs.nixlore.dev>
In-Reply-To: <382545@nixpkgs.nixlore.dev>
References: <382545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382545/commits/25c1e22861da6b861a1ee8735783c8971399cb70
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are direct dependencies so explicitly add them instead of
relying on propagation.
---
 pkgs/desktops/xfce/thunar-plugins/vcs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix b/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix
index d74a0c2720b8..f250fc8502d7 100644
--- a/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix
+++ b/pkgs/desktops/xfce/thunar-plugins/vcs/default.nix
@@ -4,6 +4,8 @@
   thunar,
   exo,
   libxfce4util,
+  gtk3,
+  glib,
   subversion,
   apr,
   aprutil,
@@ -22,6 +24,8 @@ mkXfceDerivation {
       thunar
       exo
       libxfce4util
+      gtk3
+      glib
     ]
     ++ lib.optionals withSubversion [
       apr
