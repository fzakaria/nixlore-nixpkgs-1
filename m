From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dino: Backport build fix
Date: Sun, 05 May 2024 10:22:11 +0000
Message-ID: <309240.patch.b99f35d16433@nixpkgs.nixlore.dev>
In-Reply-To: <309240@nixpkgs.nixlore.dev>
References: <309240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309240/commits/b99f35d16433c998d200443c2300fe5f308f8a5d
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/dino/default.nix  | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index 19e84a5f3079..01b94867118a 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub
+{ lib, stdenv, fetchFromGitHub, fetchpatch
 , buildPackages
 , vala, cmake, ninja, wrapGAppsHook4, pkg-config, gettext
 , gobject-introspection, glib, gdk-pixbuf, gtk4, glib-networking
@@ -34,6 +34,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-smy/t6wTCnG0kuRFKwyeLENKqOQDhL0fZTtj3BHo6kw=";
   };
 
+  patches = [
+    # Backport to fix build after Vala-c update to 0.56.17
+    (fetchpatch {
+      url = "https://github.com/dino/dino/commit/657502955567dd538e56f300e075c7db52e25d74.patch";
+      postFetch = ''
+        substituteInPlace $out --replace plugins/openpgp/vapi/gpgme.vapi plugins/gpgme-vala/vapi/gpgme.vapi
+      '';
+      hash = "sha256-95YhtcgfrqcnF6oRUyv/F6NLeLF3qO5h0p60VDqOnzc=";
+    })
+  ];
+
   postPatch = ''
     # don't overwrite manually set version information
     substituteInPlace CMakeLists.txt \
