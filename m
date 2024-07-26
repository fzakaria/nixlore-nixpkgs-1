From: "Fabian Freihube" <fabian@freihube.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xournalpp: fix missing icons that prevent start
Date: Fri, 26 Jul 2024 12:41:09 +0000
Message-ID: <330162.patch.77cd0d3fa14a@nixpkgs.nixlore.dev>
In-Reply-To: <330162@nixpkgs.nixlore.dev>
References: <330162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330162/commits/77cd0d3fa14a459e7b859b38aefdd090510cedee
X-GitHub-Login: TheDelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/xournalpp/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/graphics/xournalpp/default.nix b/pkgs/applications/graphics/xournalpp/default.nix
index 2c61584dae5a..3527f96bf5b9 100644
--- a/pkgs/applications/graphics/xournalpp/default.nix
+++ b/pkgs/applications/graphics/xournalpp/default.nix
@@ -6,6 +6,7 @@
 , wrapGAppsHook3
 , pkg-config
 
+, adwaita-icon-theme
 , alsa-lib
 , binutils
 , glib
@@ -63,6 +64,12 @@ stdenv.mkDerivation rec {
 
   buildFlags = [ "translations" ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${adwaita-icon-theme}/share"
+    )
+  '';
+
   meta = with lib; {
     description = "Xournal++ is a handwriting Notetaking software with PDF annotation support";
     homepage    = "https://xournalpp.github.io/";
