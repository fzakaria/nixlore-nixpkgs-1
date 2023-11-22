From: "Cabia Rangris" <cab@cab.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.gnome-calculator: add itself to wrapper path
Date: Wed, 22 Nov 2023 18:42:04 +0000
Message-ID: <269258.patch.c5d19bb054d6@nixpkgs.nixlore.dev>
In-Reply-To: <269258@nixpkgs.nixlore.dev>
References: <269258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269258/commits/c5d19bb054d6287d4d614514f00c10d0513e99a5
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Search provider (in libexec) expects gnome-calculator to be in PATH
---
 pkgs/desktops/gnome/core/gnome-calculator/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/desktops/gnome/core/gnome-calculator/default.nix b/pkgs/desktops/gnome/core/gnome-calculator/default.nix
index 6d3d4b394f5e..0595ecaa60d1 100644
--- a/pkgs/desktops/gnome/core/gnome-calculator/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-calculator/default.nix
@@ -64,6 +64,12 @@ stdenv.mkDerivation rec {
     export HOME=$TMPDIR
   '';
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "$out/bin"
+    )
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gnome-calculator";
