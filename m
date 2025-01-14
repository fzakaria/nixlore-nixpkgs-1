From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lsp-plugins: 1.2.16 -> 1.2.20
Date: Tue, 14 Jan 2025 22:54:12 +0000
Message-ID: <373878.patch.6aacfc1bc9a1@nixpkgs.nixlore.dev>
In-Reply-To: <373878@nixpkgs.nixlore.dev>
References: <373878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373878/commits/6aacfc1bc9a1d3b76824fc54539e8ce74aad4f3c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lsp-plugins/lsp-plugins/compare/1.2.16...1.2.20

Changelog: https://github.com/lsp-plugins/lsp-plugins/releases/tag/1.2.20
---
 pkgs/applications/audio/lsp-plugins/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
index 89cbd99851d8..9765d9c8fdbb 100644
--- a/pkgs/applications/audio/lsp-plugins/default.nix
+++ b/pkgs/applications/audio/lsp-plugins/default.nix
@@ -11,19 +11,27 @@
   lv2,
   cairo,
   ladspaH,
+  gst_all_1,
   php,
   libXrandr,
 }:
 
 stdenv.mkDerivation rec {
   pname = "lsp-plugins";
-  version = "1.2.16";
+  version = "1.2.20";
 
   src = fetchurl {
     url = "https://github.com/lsp-plugins/lsp-plugins/releases/download/${version}/lsp-plugins-src-${version}.tar.gz";
-    sha256 = "sha256-w2BUIF44z78syLroQk2asVXA5bt9P9POiuwxpnlkc8o=";
+    sha256 = "sha256-yohg3Ka/see8q6NCwVPl/F06AlyR22akQz43gp+1kck=";
   };
 
+  # By default, GStreamer plugins are installed right alongside GStreamer itself
+  # We can't do that in Nixpkgs, so lets install it to $out/lib like other plugins
+  postPatch = ''
+    substituteInPlace modules/lsp-plugin-fw/src/Makefile \
+      --replace-fail '$(shell pkg-config --variable=pluginsdir gstreamer-1.0)' '$(LIBDIR)/gstreamer-1.0'
+  '';
+
   outputs = [
     "out"
     "dev"
@@ -36,6 +44,8 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
   buildInputs = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
     jack2
     libsndfile
     libGLU
