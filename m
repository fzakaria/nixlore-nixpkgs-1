From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dune3d: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:56:10 +0000
Message-ID: <601289.patch.e9c009691f5f@nixpkgs.nixlore.dev>
In-Reply-To: <601289@nixpkgs.nixlore.dev>
References: <601289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601289/commits/e9c009691f5f74de4f121e81628879d09379a7b2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dune3d/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dune3d/package.nix b/pkgs/by-name/du/dune3d/package.nix
index 04ff6cc17f83..9c132e25f9e1 100644
--- a/pkgs/by-name/du/dune3d/package.nix
+++ b/pkgs/by-name/du/dune3d/package.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QaWdDz+cjceIKDJTZLEbPspClZKtP02YiMtu6mwI6/o=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     gobject-introspection
@@ -44,6 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wrapGAppsHook3
     libxml2 # for xmllints
+    # Runs make_icon_texture_atlas.py
+    (python3.withPackages (pp: [
+      pp.pygobject3
+    ]))
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
@@ -58,9 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     libspnav
     (if stdenv.hostPlatform.isLinux then libuuid else libossp_uuid)
     opencascade-occt
-    (python3.withPackages (pp: [
-      pp.pygobject3
-    ]))
   ];
 
   env.CASROOT = opencascade-occt;
