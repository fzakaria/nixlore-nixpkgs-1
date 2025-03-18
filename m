From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glycin-loaders: enable strictDeps
Date: Tue, 18 Mar 2025 07:45:29 +0000
Message-ID: <390882.patch.65dac76fd461@nixpkgs.nixlore.dev>
In-Reply-To: <390882@nixpkgs.nixlore.dev>
References: <390882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390882/commits/65dac76fd461d4d42beb32e320d38ab4cf56130d
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glycin-loaders/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index 67e7d535c4d3..8727e5468ef7 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -6,6 +6,7 @@
   bubblewrap,
   cairo,
   cargo,
+  gettext,
   git,
   gnome,
   gtk4,
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cargo
+    gettext # for msgfmt
     git
     meson
     ninja
@@ -64,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dvapi=false"
   ];
 
+  strictDeps = true;
+
   passthru = {
     updateScript = gnome.updateScript {
       attrPath = "glycin-loaders";
