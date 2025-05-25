From: "MathewHDYT" <48954742+MathewHDYT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gjay: fix build by applying custom fix
Date: Sun, 25 May 2025 09:30:46 +0000
Message-ID: <410746.patch.2ee26d5b7208@nixpkgs.nixlore.dev>
In-Reply-To: <410746@nixpkgs.nixlore.dev>
References: <410746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410746/commits/2ee26d5b7208f9181b3284ac686bcc9e13655bef
X-GitHub-Login: MathewHDYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gj/gjay/add_missing_include.patch | 24 +++++++++++++++++++
 pkgs/by-name/gj/gjay/package.nix              |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/gj/gjay/add_missing_include.patch

diff --git a/pkgs/by-name/gj/gjay/add_missing_include.patch b/pkgs/by-name/gj/gjay/add_missing_include.patch
new file mode 100644
index 000000000000..8215770e46f9
--- /dev/null
+++ b/pkgs/by-name/gj/gjay/add_missing_include.patch
@@ -0,0 +1,24 @@
+diff --git a/ui_playlist_view.c b/ui_playlist_view.c
+index 862f350..f941f10 100644
+--- a/ui_playlist_view.c
++++ b/ui_playlist_view.c
+@@ -27,6 +27,7 @@
+ #include "gjay.h"
+ #include "ui.h"
+ #include "playlist.h"
++#include "play_common.h"
+ 
+ enum {
+    ARTIST_COLUMN,
+diff --git a/ui_selection_view.c b/ui_selection_view.c
+index d7e7b12..9d04afc 100644
+--- a/ui_selection_view.c
++++ b/ui_selection_view.c
+@@ -28,6 +28,7 @@
+ #include "gjay.h"
+ #include "ui.h"
+ #include "rgbhsv.h"
++#include "play_common.h"
+ 
+ enum {
+    ARTIST_COLUMN,
diff --git a/pkgs/by-name/gj/gjay/package.nix b/pkgs/by-name/gj/gjay/package.nix
index b58e8ba492e8..bb7349367310 100644
--- a/pkgs/by-name/gj/gjay/package.nix
+++ b/pkgs/by-name/gj/gjay/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
   ];
 
   hardeningDisable = [ "format" ];
+  patches = [ ./add_missing_include.patch ];
 
   meta = with lib; {
     description = "Generates playlists such that each song sounds good following the previous song";
