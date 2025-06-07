From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsjtz: 2.7.0-rc7-1.43 -> 2.7.0-rc7-1.48
Date: Sat, 07 Jun 2025 09:20:09 +0000
Message-ID: <414690.patch.b93f025e8dbe@nixpkgs.nixlore.dev>
In-Reply-To: <414690@nixpkgs.nixlore.dev>
References: <414690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414690/commits/b93f025e8dbe5c991f14451816fc3692dab331d5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsjtz/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
index a58b8fda01a5..dd0d5e25220b 100644
--- a/pkgs/by-name/ws/wsjtz/package.nix
+++ b/pkgs/by-name/ws/wsjtz/package.nix
@@ -1,19 +1,19 @@
 {
-  wsjtx,
-  fetchzip,
   lib,
+  fetchzip,
+  wsjtx,
 }:
 
 wsjtx.overrideAttrs (old: rec {
   pname = "wsjtz";
-  version = "2.7.0-rc7-1.43";
+  version = "2.7.0-rc7-1.48";
 
   src = fetchzip {
     url = "mirror://sourceforge/wsjt-z/Source/wsjtz-${version}.zip";
-    hash = "sha256-m+P83S5P9v3NPtifc+XjZm/mAOs+NT9fTWXisxuWtZo=";
+    hash = "sha256-8PHbBlF0MtIgLn4HCFkbGivy8vBwg7NbvjMLaRj+4nI=";
   };
 
-  postFixup = ''
+  postInstall = ''
     mv $out/bin/wsjtx $out/bin/wsjtz
     mv $out/bin/wsjtx_app_version $out/bin/wsjtz_app_version
   '';
@@ -21,7 +21,7 @@ wsjtx.overrideAttrs (old: rec {
   meta = {
     description = "WSJT-X fork, primarily focused on automation and enhanced functionality";
     homepage = "https://sourceforge.net/projects/wsjt-z/";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       scd31
