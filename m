From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] cheese: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:11:40 +0000
Message-ID: <600996.patch.6ac0b6c5a3d9@nixpkgs.nixlore.dev>
In-Reply-To: <600996@nixpkgs.nixlore.dev>
References: <600996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600996/commits/6ac0b6c5a3d96c3531d4df870045ef756a4a0c05
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cheese/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ch/cheese/package.nix b/pkgs/by-name/ch/cheese/package.nix
index fa7535f31756..b827b5c1d23d 100644
--- a/pkgs/by-name/ch/cheese/package.nix
+++ b/pkgs/by-name/ch/cheese/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   gettext,
   fetchurl,
+  gobject-introspection,
   wrapGAppsHook3,
   gnome-video-effects,
   libcanberra-gtk3,
@@ -47,11 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XyGFxMmeVN3yuLr2DIKBmVDlSVLhMuhjmHXz7cv49o4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     appstream-glib
     docbook_xml_dtd_43
     docbook-xsl-nons
     gettext
+    gobject-introspection
     gtk-doc
     itstool
     libxml2
