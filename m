From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] uwsm: 0.17.2 -> 0.17.4
Date: Wed, 28 Aug 2024 18:55:31 +0000
Message-ID: <337999.patch.bb9ef197f340@nixpkgs.nixlore.dev>
In-Reply-To: <337999@nixpkgs.nixlore.dev>
References: <337999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337999/commits/bb9ef197f3409a352b9f6f91759b40096ca7705c
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove Hyprland, Sway path injection
uwsm now works without it when path is specified directly

(cherry picked from commit 52aa79e4c94b3088f4e248acec9e0db2eeb01818)
---
 pkgs/by-name/uw/uwsm/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index 2ec573bbe545..c2669826e91c 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -14,13 +14,9 @@
   newt,
   python3Packages,
   util-linux,
-  hyprland,
-  sway,
   fumonSupport ? true,
   uuctlSupport ? true,
   uwsmAppSupport ? true,
-  hyprlandSupport ? false,
-  swaySupport ? false,
 }:
 let
   python = python3Packages.python.withPackages (ps: [
@@ -31,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "uwsm";
-  version = "0.17.2";
+  version = "0.17.4";
 
   src = fetchFromGitHub {
     owner = "Vladimir-csp";
     repo = "uwsm";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-7RPz0VOUJ4fFhxNq+/s+/YEvy03XXgssggPn/JtOZI4=";
+    hash = "sha256-wjKFaZBEA5nbUob6czwJqny62rJdCoWEM3IUl1fTWOw=";
   };
 
   nativeBuildInputs = [
@@ -73,14 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall =
     let
       wrapperArgs = ''
-        --prefix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}" \
-        --suffix PATH : "${
-          lib.makeBinPath (
-            # uwsm as of 0.17.2 can load WMs like sway and hyprland by path
-            # but this is still needed as a fallback
-            lib.optionals hyprlandSupport [ hyprland ] ++ lib.optionals swaySupport [ sway ]
-          )
-        }"
+        --prefix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}"
       '';
     in
     ''
