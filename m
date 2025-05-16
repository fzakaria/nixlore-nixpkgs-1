From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-keyring: fix cross compilation
Date: Fri, 16 May 2025 16:11:41 +0000
Message-ID: <407664.patch.2fc6813c6706@nixpkgs.nixlore.dev>
In-Reply-To: <407664@nixpkgs.nixlore.dev>
References: <407664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407664/commits/2fc6813c6706ba5679c82886b868648770151cab
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-keyring/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-keyring/package.nix b/pkgs/by-name/gn/gnome-keyring/package.nix
index 707b5570068e..1a100db5fc94 100644
--- a/pkgs/by-name/gn/gnome-keyring/package.nix
+++ b/pkgs/by-name/gn/gnome-keyring/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     gettext
+    glib # for glib-genmarshal
     libxslt
     docbook-xsl-nons
     docbook_xml_dtd_43
@@ -87,6 +88,7 @@ stdenv.mkDerivation rec {
   # - https://github.com/NixOS/nixpkgs/issues/51121
   # - At least “gnome-keyring:gkm::xdg-store / xdg-trust” is still flaky on 48.beta.
   doCheck = false;
+  strictDeps = true;
 
   checkPhase = ''
     runHook postCheck
