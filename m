From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanomsg: 1.1.5 -> 1.2.1
Date: Sun, 11 May 2025 04:06:19 +0000
Message-ID: <406055.patch.6492c1373ade@nixpkgs.nixlore.dev>
In-Reply-To: <406055@nixpkgs.nixlore.dev>
References: <406055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406055/commits/6492c1373ade3dbc4250665e59c505753dc93fda
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanomsg/package.nix | 31 ++++++++---------------------
 1 file changed, 8 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/na/nanomsg/package.nix b/pkgs/by-name/na/nanomsg/package.nix
index f1487c0c0955..54d455a59da3 100644
--- a/pkgs/by-name/na/nanomsg/package.nix
+++ b/pkgs/by-name/na/nanomsg/package.nix
@@ -3,41 +3,26 @@
   stdenv,
   cmake,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
-stdenv.mkDerivation rec {
-  version = "1.1.5";
+stdenv.mkDerivation (finalAttrs: {
   pname = "nanomsg";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "nanomsg";
     repo = "nanomsg";
-    rev = version;
-    sha256 = "01ddfzjlkf2dgijrmm3j3j8irccsnbgfvjcnwslsfaxnrmrq5s64";
+    tag = finalAttrs.version;
+    hash = "sha256-yg8PpiIzIzRIkTztFyHmWOwYkeC9fGBwm1J9Rgr41jY=";
   };
 
-  patches = [
-    # Add pkgconfig fix from https://github.com/nanomsg/nanomsg/pull/1085
-    (fetchpatch {
-      url = "https://github.com/nanomsg/nanomsg/commit/e3323f19579529d272cb1d55bd6b653c4f34c064.patch";
-      sha256 = "URz7TAqqpKxqjgvQqNX4WNSShwiEzAvO2h0hCZ2NhVY=";
-    })
-  ];
-
   nativeBuildInputs = [ cmake ];
 
-  # https://github.com/nanomsg/nanomsg/issues/1082
-  postPatch = ''
-    substituteInPlace src/pkgconfig.in \
-      --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
-  '';
-
-  meta = with lib; {
+  meta = {
     description = "Socket library that provides several common communication patterns";
     homepage = "https://nanomsg.org/";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "nanocat";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
