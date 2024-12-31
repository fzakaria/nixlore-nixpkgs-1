From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] xfce.libxfce4ui: Explicitly add perl
Date: Tue, 31 Dec 2024 14:50:01 +0000
Message-ID: <369692.patch.267ff42cd70f@nixpkgs.nixlore.dev>
In-Reply-To: <369692@nixpkgs.nixlore.dev>
References: <369692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369692/commits/267ff42cd70f34971bc1cf59efc2fa827faf00f9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds because xfce.xfce4-dev-tools propagates intltool, which
propagates perl. But since Xfce is actively getting rid of intltool
let's get ready for it.
---
 pkgs/desktops/xfce/core/libxfce4ui/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/xfce/core/libxfce4ui/default.nix b/pkgs/desktops/xfce/core/libxfce4ui/default.nix
index 780c3ca990f8..12c2d2968159 100644
--- a/pkgs/desktops/xfce/core/libxfce4ui/default.nix
+++ b/pkgs/desktops/xfce/core/libxfce4ui/default.nix
@@ -2,6 +2,7 @@
   mkXfceDerivation,
   lib,
   gobject-introspection,
+  perl,
   vala,
   libICE,
   libSM,
@@ -23,6 +24,7 @@ mkXfceDerivation {
 
   nativeBuildInputs = [
     gobject-introspection
+    perl
     vala
   ];
 
