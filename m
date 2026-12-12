From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] wxmaxima: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:19:07 +0000
Message-ID: <601097.patch.376b635363bb@nixpkgs.nixlore.dev>
In-Reply-To: <601097@nixpkgs.nixlore.dev>
References: <601097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601097/commits/376b635363bb4b43dfe54c0769bffa2405234737
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxmaxima/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wx/wxmaxima/package.nix b/pkgs/by-name/wx/wxmaxima/package.nix
index 6823254cc34f..78e95d6aabf8 100644
--- a/pkgs/by-name/wx/wxmaxima/package.nix
+++ b/pkgs/by-name/wx/wxmaxima/package.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
     glib
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     wrapGAppsHook3
     cmake
@@ -40,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DwxWidgets_LIBRARIES=${wxwidgets_3_3}/lib"
+    "-DwxWidgets_CONFIG_EXECUTABLE=${lib.getExe' (lib.getDev wxwidgets_3_3) "wx-config"}"
   ];
 
   preConfigure = ''
