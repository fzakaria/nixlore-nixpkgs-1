From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] mate.mate-icon-theme: fix cross build
Date: Mon, 20 Jan 2025 13:21:03 +0000
Message-ID: <375316.patch.d250da2fa343@nixpkgs.nixlore.dev>
In-Reply-To: <375316@nixpkgs.nixlore.dev>
References: <375316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375316/commits/d250da2fa343a78eecbd332bab8479a9ece6f7ca
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-icon-theme/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/mate-icon-theme/default.nix b/pkgs/desktops/mate/mate-icon-theme/default.nix
index 51f1b1f0587b..cac58974bf64 100644
--- a/pkgs/desktops/mate/mate-icon-theme/default.nix
+++ b/pkgs/desktops/mate/mate-icon-theme/default.nix
@@ -20,9 +20,16 @@ stdenv.mkDerivation rec {
     sha256 = "lNYHkGDKXfdFQpId5O6ji30C0HVhyRk1bZXeh2+abTo=";
   };
 
+  postPatch = ''
+    # configure script does not recognize utils when cross-compiling
+    substituteInPlace ./configure \
+      --replace-fail 'have_utils=no' 'have_utils=yes'
+  '';
+
   nativeBuildInputs = [
     pkg-config
     gettext
+    gtk3 # gtk-update-icon-cache
     iconnamingutils
   ];
 
@@ -38,7 +45,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     for theme in "$out"/share/icons/*; do
-      "${gtk3.out}/bin/gtk-update-icon-cache" "$theme"
+      gtk-update-icon-cache "$theme"
     done
   '';
 
