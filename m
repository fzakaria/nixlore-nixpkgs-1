From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jamin: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:14:25 +0000
Message-ID: <601211.patch.388f6f9f9a43@nixpkgs.nixlore.dev>
In-Reply-To: <601211@nixpkgs.nixlore.dev>
References: <601211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601211/commits/388f6f9f9a4391edb579435d742fed90e5907166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jamin/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ja/jamin/package.nix b/pkgs/by-name/ja/jamin/package.nix
index 9b64872a07d6..242ccfed5e9a 100644
--- a/pkgs/by-name/ja/jamin/package.nix
+++ b/pkgs/by-name/ja/jamin/package.nix
@@ -4,6 +4,7 @@
   fetchgit,
   fetchpatch,
   fftwFloat,
+  glib,
   gtk3,
   ladspaPlugins,
   libjack2,
@@ -46,9 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = "./autogen.sh";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoconf
     automake
+    glib # glib-gettextize and AM_GLIB_GNU_GETTEXT
     intltool
     libtool
     pkg-config
