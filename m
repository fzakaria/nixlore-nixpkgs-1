From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] xfce.xfce4-systemload-plugin: Enable optional features
Date: Fri, 27 Dec 2024 14:12:54 +0000
Message-ID: <368555.patch.f24742053630@nixpkgs.nixlore.dev>
In-Reply-To: <368555@nixpkgs.nixlore.dev>
References: <368555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368555/commits/f247420536307207d0c577d80d76b19ddf104bfc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-systemload-plugin/-/blob/xfce4-systemload-plugin-1.3.3/configure.ac#L57-L61
---
 .../xfce/panel-plugins/xfce4-systemload-plugin/default.nix    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin/default.nix
index 2dacc464dca0..2128d9e99497 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin/default.nix
@@ -5,7 +5,9 @@
   gettext,
   pkg-config,
   xfce4-panel,
+  libgtop,
   libxfce4ui,
+  upower,
   xfconf,
   gitUpdater,
 }:
@@ -28,7 +30,9 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    libgtop
     libxfce4ui
+    upower
     xfce4-panel
     xfconf
   ];
