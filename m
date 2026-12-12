From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] typography: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:45:47 +0000
Message-ID: <601197.patch.cd25847fe2d7@nixpkgs.nixlore.dev>
In-Reply-To: <601197@nixpkgs.nixlore.dev>
References: <601197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601197/commits/cd25847fe2d7bb8cc780184abf282e253f6e135d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typography/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ty/typography/package.nix b/pkgs/by-name/ty/typography/package.nix
index cbfc3d1a6b06..5ceca91aaddf 100644
--- a/pkgs/by-name/ty/typography/package.nix
+++ b/pkgs/by-name/ty/typography/package.nix
@@ -2,6 +2,8 @@
   appstream,
   desktop-file-utils,
   fetchFromGitLab,
+  gettext,
+  gtk4,
   lib,
   libadwaita,
   meson,
@@ -24,9 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     forceFetchGit = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     appstream
     desktop-file-utils
+    gettext
+    gtk4 # gtk4-update-icon-cache
     meson
     ninja
     pkg-config
