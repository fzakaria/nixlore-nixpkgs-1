From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] umockdev: fix unpatched shebang for umockdev-wrapper
Date: Thu, 10 Dec 2026 12:43:33 +0000
Message-ID: <600331.patch.797b81073b3e@nixpkgs.nixlore.dev>
In-Reply-To: <600331@nixpkgs.nixlore.dev>
References: <600331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600331/commits/797b81073b3e10b079ef9f2031220ebd7a54df45
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umockdev/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
index c65d868a4c23..de5eee06b1b6 100644
--- a/pkgs/by-name/um/umockdev/package.nix
+++ b/pkgs/by-name/um/umockdev/package.nix
@@ -3,6 +3,7 @@
   lib,
   docbook-xsl-nons,
   fetchurl,
+  bashNonInteractive,
   glib,
   gobject-introspection,
   gtk-doc,
@@ -64,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     glib
     systemdMinimal
     libpcap
