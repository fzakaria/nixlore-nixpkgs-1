From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-shell: Fix default WM settings
Date: Sat, 01 Mar 2025 21:11:47 +0000
Message-ID: <386214.patch.12bb4d448ea7@nixpkgs.nixlore.dev>
In-Reply-To: <386214@nixpkgs.nixlore.dev>
References: <386214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386214/commits/12bb4d448ea7d564f1151d7089d339009726f163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome-shell contains GSettings schema overrides for Mutter.
Since we do not have global FHS path for schemas, we compile schemas
locally per package and overrides for another package have no effect.
As a workaround, let’s copy the the Mutter schema here so it ends up
being included in gnome-shell’s `gschemas.compiled`.

This also has an effect on `gnome.nixos-gsettings-overrides`,
which pulls in schemas and overrides from `gnome-shell`.
---
 pkgs/by-name/gn/gnome-shell/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index a19b05d19a05..f6a1ecd6770c 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -190,6 +190,13 @@ stdenv.mkDerivation (finalAttrs: {
     rm data/theme/gnome-shell-{light,dark}.css
   '';
 
+  preInstall = ''
+    # gnome-shell contains GSettings schema overrides for Mutter.
+    schemadir="$out/share/glib-2.0/schemas"
+    mkdir -p "$schemadir"
+    cp "${glib.getSchemaPath mutter}/org.gnome.mutter.gschema.xml" "$schemadir"
+  '';
+
   postInstall = ''
     # Pull in WebP and JXL support for gnome-backgrounds.
     # In postInstall to run before gappsWrapperArgsHook.
