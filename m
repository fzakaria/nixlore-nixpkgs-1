From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] palette: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:45:44 +0000
Message-ID: <601197.patch.7edae5c173e4@nixpkgs.nixlore.dev>
In-Reply-To: <601197@nixpkgs.nixlore.dev>
References: <601197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601197/commits/7edae5c173e44f5784f229c77770bf0e6f53f6e2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/palette/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/palette/package.nix b/pkgs/by-name/pa/palette/package.nix
index d6596b8a0dbe..29927747bc6d 100644
--- a/pkgs/by-name/pa/palette/package.nix
+++ b/pkgs/by-name/pa/palette/package.nix
@@ -2,6 +2,8 @@
   appstream,
   desktop-file-utils,
   fetchFromGitLab,
+  gettext,
+  gtk4,
   lib,
   libadwaita,
   meson,
@@ -25,9 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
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
