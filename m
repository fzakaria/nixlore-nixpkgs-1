From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] contrast: add updateScript
Date: Wed, 26 Jun 2024 00:36:14 +0000
Message-ID: <322526.patch.5759dfddf24b@nixpkgs.nixlore.dev>
In-Reply-To: <322526@nixpkgs.nixlore.dev>
References: <322526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322526/commits/5759dfddf24bf1deaf6f4cce2c9bccd0b7d835f5
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/contrast/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/contrast/package.nix b/pkgs/by-name/co/contrast/package.nix
index 17b9abadbf2b..12dbc1c637a8 100644
--- a/pkgs/by-name/co/contrast/package.nix
+++ b/pkgs/by-name/co/contrast/package.nix
@@ -11,6 +11,7 @@
   libadwaita,
   meson,
   ninja,
+  nix-update-script,
   pango,
   pkg-config,
   rustPlatform,
@@ -57,6 +58,10 @@ stdenv.mkDerivation rec {
     pango
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Checks whether the contrast between two colors meet the WCAG requirements";
     homepage = "https://gitlab.gnome.org/World/design/contrast";
