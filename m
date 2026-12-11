From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] xpilot-ng: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:42 +0000
Message-ID: <600992.patch.dbafcc94fb20@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/dbafcc94fb20ab133931ac91d4c27197b47656ff
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpilot-ng/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xp/xpilot-ng/package.nix b/pkgs/by-name/xp/xpilot-ng/package.nix
index 1b5513763f13..4ab3ec3e9872 100644
--- a/pkgs/by-name/xp/xpilot-ng/package.nix
+++ b/pkgs/by-name/xp/xpilot-ng/package.nix
@@ -21,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
     url = "mirror://sourceforge/xpilot/xpilot_ng/xpilot-ng-${finalAttrs.version}/xpilot-ng-${finalAttrs.version}.tar.gz";
     hash = "sha256-8ocJPHV6cSMgAPIQ7kpO3szJ6K8IF9W+QwhOhK69Rwk=";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
   buildInputs = [
     libx11
     libsm
@@ -35,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxxf86misc
   ];
 
+  configureFlags = [
+    "ac_cv_path_SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}"
+  ];
+
   patches = [
     ./xpilot-ng-gcc-14-fix.patch
     ./xpilot-ng-sdl-window-fix.patch
