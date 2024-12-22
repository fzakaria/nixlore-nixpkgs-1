From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] geary: Re-add libxml2 build dependency
Date: Sun, 22 Dec 2024 00:21:13 +0000
Message-ID: <367247.patch.3df96471b59c@nixpkgs.nixlore.dev>
In-Reply-To: <367247@nixpkgs.nixlore.dev>
References: <367247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367247/commits/3df96471b59cb41eb1b1944331b3a5ba593326e3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this glib tools complain at build time:

    [6/708] Generating ui/org.gnome.Geary_h with a custom command
    xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH

Partially reverts c5aa34f7ae28b5409b90d0d03891f042682f204a.
---
 pkgs/by-name/ge/geary/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
index bb7552f068df..719519e77931 100644
--- a/pkgs/by-name/ge/geary/package.nix
+++ b/pkgs/by-name/ge/geary/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation rec {
     gettext
     gobject-introspection
     itstool
+    libxml2 # for xmllint for xml-stripblanks preprocessing
     meson
     ninja
     pkg-config
