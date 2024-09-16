From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uwsm: pass python-bin meson option
Date: Mon, 16 Sep 2024 09:11:13 +0000
Message-ID: <342250.patch.04e887177324@nixpkgs.nixlore.dev>
In-Reply-To: <342250@nixpkgs.nixlore.dev>
References: <342250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342250/commits/04e88717732460acb7ef1cce758b8a63f0cce3ec
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enable man output dir
---
 pkgs/by-name/uw/uwsm/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index 3e6db1d64791..7df5b832c746 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -60,12 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
       "uuctl" = uuctlSupport;
       "man-pages" = true;
     })
+    (lib.mesonOption "python-bin" python.interpreter)
   ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
   postInstall =
     let
       wrapperArgs = ''
@@ -85,6 +82,15 @@ stdenv.mkDerivation (finalAttrs: {
       ''}
     '';
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Universal wayland session manager";
     homepage = "https://github.com/Vladimir-csp/uwsm";
