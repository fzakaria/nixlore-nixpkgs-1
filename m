From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] freefilesync: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:20:50 +0000
Message-ID: <601005.patch.aa4c672f796c@nixpkgs.nixlore.dev>
In-Reply-To: <601005@nixpkgs.nixlore.dev>
References: <601005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601005/commits/aa4c672f796c68c8f66b31eceb9abdabfac83a97
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefilesync/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
index 5ef1933abcb5..2e16376ac0b6 100644
--- a/pkgs/by-name/fr/freefilesync/package.nix
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -69,8 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     touch zen/warn_static.h
+    substituteInPlace FreeFileSync/Source/Makefile FreeFileSync/Source/RealTimeSync/Makefile \
+      --replace-fail "wx-config" "${lib.getExe' (lib.getDev wxwidgets_3_3_4) "wx-config"}"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     copyDesktopItems
     pkg-config
