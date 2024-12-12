From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pipeline: use system gettext
Date: Thu, 12 Dec 2024 08:43:22 +0000
Message-ID: <364514.patch.5f843d975e8c@nixpkgs.nixlore.dev>
In-Reply-To: <364514@nixpkgs.nixlore.dev>
References: <364514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364514/commits/5f843d975e8c091381f0cde1e4a05eff36438313
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipeline/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
index 92da1b60cf60..e0213f95d0a5 100644
--- a/pkgs/by-name/pi/pipeline/package.nix
+++ b/pkgs/by-name/pi/pipeline/package.nix
@@ -18,6 +18,7 @@
   blueprint-compiler,
   sqlite,
   clapper,
+  gettext,
   gst_all_1,
   gtuber,
   glib-networking,
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-base
     (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
     gst_all_1.gst-plugins-bad
+    gettext
     gtuber
     glib-networking # For GIO_EXTRA_MODULES. Fixes "TLS support is not available"
   ];
