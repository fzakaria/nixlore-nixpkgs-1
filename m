From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] drumgizmo: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:14:24 +0000
Message-ID: <601211.patch.04a2200d4d37@nixpkgs.nixlore.dev>
In-Reply-To: <601211@nixpkgs.nixlore.dev>
References: <601211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601211/commits/04a2200d4d37c96da652fe5dca049614e2f6d0c1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drumgizmo/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/drumgizmo/package.nix b/pkgs/by-name/dr/drumgizmo/package.nix
index cec7e8fff649..8e5c5b1c8dee 100644
--- a/pkgs/by-name/dr/drumgizmo/package.nix
+++ b/pkgs/by-name/dr/drumgizmo/package.nix
@@ -5,6 +5,7 @@
   fetchDebianPatch,
   alsa-lib,
   expat,
+  gettext,
   glib,
   libjack2,
   libxext,
@@ -40,7 +41,13 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--enable-lv2" ];
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+  ];
 
   buildInputs = [
     alsa-lib
