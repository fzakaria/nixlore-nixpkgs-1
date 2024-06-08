From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cartridges: ensure tls support
Date: Sat, 08 Jun 2024 21:28:43 +0000
Message-ID: <318369.patch.261bd913b0c8@nixpkgs.nixlore.dev>
In-Reply-To: <318369@nixpkgs.nixlore.dev>
References: <318369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318369/commits/261bd913b0c8e0aa565323e1d47660149aee39f6
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartridges/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index 31ddaf419bfc..eeb20dbfda77 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -6,6 +6,7 @@
   blueprint-compiler,
   desktop-file-utils,
   gobject-introspection,
+  glib-networking,
   libadwaita,
   meson,
   ninja,
@@ -38,7 +39,10 @@ python3Packages.buildPythonApplication rec {
     wrapGAppsHook4
   ];
 
-  buildInputs = [ libadwaita ];
+  buildInputs = [
+    glib-networking
+    libadwaita
+  ];
 
   dependencies = with python3Packages; [
     pillow
