From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mupdf: fix includedir in pkg-config file
Date: Fri, 08 Dec 2023 02:08:55 +0000
Message-ID: <272809.patch.336faa6fda8c@nixpkgs.nixlore.dev>
In-Reply-To: <272809@nixpkgs.nixlore.dev>
References: <272809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272809/commits/336faa6fda8c9f668fd3f6ed3c6f71fdb74205e8
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/applications/misc/mupdf/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index db08bd5c14ce..5fdb9c917916 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -154,14 +154,14 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/lib/pkgconfig"
     cat >"$out/lib/pkgconfig/mupdf.pc" <<EOF
     prefix=$out
-    libdir=$out/lib
-    includedir=$out/include
+    libdir=\''${prefix}/lib
+    includedir=\''${prefix}/include
 
     Name: mupdf
     Description: Library for rendering PDF documents
     Version: ${version}
-    Libs: -L$out/lib -lmupdf
-    Cflags: -I$dev/include
+    Libs: -L\''${libdir} -lmupdf
+    Cflags: -I\''${includedir}
     EOF
 
     moveToOutput "bin" "$bin"
