From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poppler: pull in missing `libtiff` dependency
Date: Wed, 01 Jan 2025 21:52:04 +0000
Message-ID: <370052.patch.1bb562eb149a@nixpkgs.nixlore.dev>
In-Reply-To: <370052@nixpkgs.nixlore.dev>
References: <370052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370052/commits/1bb562eb149a1e45ce306e05fab912f3816c70ec
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the `staging` build fails as:

    poppler-glib> CMake Error at CMakeLists.txt:162 (MESSAGE):
    poppler-glib>   Could not find the 4.1 version of TIFF.  If you're not interested in the
    poppler-glib>   features it provides set the cmake ENABLE_LIBTIFF option to OFF
---
 pkgs/development/libraries/poppler/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 74984f5d3bd2..424dd1d60859 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -15,6 +15,7 @@
   libiconv,
   libintl,
   libjpeg,
+  libtiff,
   ninja,
   openjpeg,
   pkg-config,
@@ -123,6 +124,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     ++ lib.optionals (!minimal) [
       cairo
       lcms
+      libtiff
       curl
       nss
     ]
