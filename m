From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] almanah: Fix build
Date: Mon, 30 Dec 2024 13:14:49 +0000
Message-ID: <369393.patch.a5b038c5e945@nixpkgs.nixlore.dev>
In-Reply-To: <369393@nixpkgs.nixlore.dev>
References: <369393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369393/commits/a5b038c5e945a3ca6f31696081b976042fbb3077
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing header was uncovered by gcc update.
---
 pkgs/by-name/al/almanah/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/al/almanah/package.nix b/pkgs/by-name/al/almanah/package.nix
index 6529d736bc1b..6cb95674d289 100644
--- a/pkgs/by-name/al/almanah/package.nix
+++ b/pkgs/by-name/al/almanah/package.nix
@@ -57,6 +57,13 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/almanah/-/commit/0ba7f05cba7feaf2ae2c220596aead5dfc676675.patch";
       sha256 = "5uvHTPzQloEq8SVt3EnZ+8mziBdXsDmu/e92/RtyFzE=";
     })
+
+    # Add missing GtkSourceView include
+    # https://gitlab.gnome.org/GNOME/almanah/-/merge_requests/23
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/almanah/-/commit/533f30c7e60437cbea7ca5ae901e768922c1a710.patch";
+      hash = "sha256-Ekhn4nRMC+fXLn4kqNwyCAg2cZru5QUcdzR1yJbcZGc=";
+    })
   ];
 
   nativeBuildInputs = [
