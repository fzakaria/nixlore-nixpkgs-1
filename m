From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] uwsm: also wrap sway and hyprland's paths
Date: Wed, 28 Aug 2024 18:55:30 +0000
Message-ID: <337999.patch.444d11818a3a@nixpkgs.nixlore.dev>
In-Reply-To: <337999@nixpkgs.nixlore.dev>
References: <337999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337999/commits/444d11818a3af6191d2a17bec33471438e51b1e6
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove this when it's not needed anymore

(cherry picked from commit 2c60d67129917da73d08a279958f1829288c8f71)
---
 pkgs/by-name/uw/uwsm/package.nix | 37 +++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index 4d7eb5cc34be..2ec573bbe545 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -14,9 +14,13 @@
   newt,
   python3Packages,
   util-linux,
+  hyprland,
+  sway,
   fumonSupport ? true,
   uuctlSupport ? true,
   uwsmAppSupport ? true,
+  hyprlandSupport ? false,
+  swaySupport ? false,
 }:
 let
   python = python3Packages.python.withPackages (ps: [
@@ -66,14 +70,31 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  postInstall = ''
-    wrapProgram $out/bin/uwsm \
-      --prefix PATH : ${lib.makeBinPath finalAttrs.propagatedBuildInputs}
-    ${lib.optionalString uuctlSupport ''
-      wrapProgram $out/bin/uuctl \
-        --prefix PATH : ${lib.makeBinPath finalAttrs.propagatedBuildInputs}
-    ''}
-  '';
+  postInstall =
+    let
+      wrapperArgs = ''
+        --prefix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}" \
+        --suffix PATH : "${
+          lib.makeBinPath (
+            # uwsm as of 0.17.2 can load WMs like sway and hyprland by path
+            # but this is still needed as a fallback
+            lib.optionals hyprlandSupport [ hyprland ] ++ lib.optionals swaySupport [ sway ]
+          )
+        }"
+      '';
+    in
+    ''
+      wrapProgram $out/bin/uwsm ${wrapperArgs}
+      ${lib.optionalString uuctlSupport ''
+        wrapProgram $out/bin/uuctl ${wrapperArgs}
+      ''}
+      ${lib.optionalString uwsmAppSupport ''
+        wrapProgram $out/bin/uwsm-app ${wrapperArgs}
+      ''}
+      ${lib.optionalString fumonSupport ''
+        wrapProgram $out/bin/fumon ${wrapperArgs}
+      ''}
+    '';
 
   meta = {
     description = "Universal wayland session manager";
