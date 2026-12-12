From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:01:28 +0000
Message-ID: <601248.patch.082f8e99e24a@nixpkgs.nixlore.dev>
In-Reply-To: <601248@nixpkgs.nixlore.dev>
References: <601248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601248/commits/082f8e99e24a384a30ce59ddf7b8c8c724e76747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 3880f928ca51..fb43bf657b65 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -12,6 +12,7 @@
   gtk3,
   gtk4,
   adwaita-icon-theme,
+  hicolor-icon-theme,
   gsettings-desktop-schemas,
   gn,
   fetchgit,
@@ -98,9 +99,14 @@ stdenv.mkDerivation {
   pname = lib.optionalString ungoogled "ungoogled-" + "chromium";
   inherit (chromium.browser) version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     ed
+    glib # Setup hook for GSETTINGS_SCHEMAS_PATH
+    hicolor-icon-theme # Setup hook for XDG_ICON_DIRS
   ];
 
   buildInputs = [
