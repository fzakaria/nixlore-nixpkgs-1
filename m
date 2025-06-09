From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crosswords: 0.3.12 -> 0.3.15
Date: Mon, 09 Jun 2025 18:34:27 +0000
Message-ID: <415376.patch.636a92342bdf@nixpkgs.nixlore.dev>
In-Reply-To: <415376@nixpkgs.nixlore.dev>
References: <415376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415376/commits/636a92342bdff6f21ef26cbdaaf4057c5b8a24d4
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Victor Engmark <victor@engmark.name>
---
 pkgs/by-name/cr/crosswords/package.nix | 28 +++++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
index e1d6b54bfc4e..f2aa015e19f6 100644
--- a/pkgs/by-name/cr/crosswords/package.nix
+++ b/pkgs/by-name/cr/crosswords/package.nix
@@ -1,52 +1,60 @@
 {
   lib,
   stdenv,
+  desktop-file-utils,
   fetchFromGitLab,
+  isocodes,
+  json-glib,
+  libadwaita,
+  libipuz,
   meson,
   ninja,
+  nix-update-script,
   pkg-config,
+  shared-mime-info,
   wrapGAppsHook4,
-  desktop-file-utils,
-  libadwaita,
-  isocodes,
-  json-glib,
-  libipuz,
 }:
 
 stdenv.mkDerivation rec {
   pname = "crosswords";
-  version = "0.3.12";
+  version = "0.3.15";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "jrb";
     repo = "crosswords";
     rev = version;
-    hash = "sha256-3RL2LJdIHmDAjXaxqsE0n5UQMsuBJWEMoyAEoSBemR0=";
+    hash = "sha256-KcHcTjPoQNA5TBXnKgudjBTV/0JbeVMJ09XVAL7SizI=";
   };
 
   nativeBuildInputs = [
+    desktop-file-utils
     meson
     ninja
     pkg-config
+    shared-mime-info
     wrapGAppsHook4
-    desktop-file-utils
   ];
 
   buildInputs = [
-    libadwaita
     isocodes
     json-glib
+    libadwaita
     libipuz
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Crossword player and editor for GNOME";
     homepage = "https://gitlab.gnome.org/jrb/crosswords";
     changelog = "https://gitlab.gnome.org/jrb/crosswords/-/blob/${version}/NEWS.md?ref_type=tags";
     license = lib.licenses.gpl3Plus;
     mainProgram = "crosswords";
-    maintainers = with lib.maintainers; [ aleksana ];
+    maintainers = with lib.maintainers; [
+      aleksana
+      l0b0
+    ];
     platforms = lib.platforms.unix;
   };
 }
