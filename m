From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xloadimage: fix build
Date: Sat, 08 Mar 2025 12:40:14 +0000
Message-ID: <388195.patch.e63e5560e94c@nixpkgs.nixlore.dev>
In-Reply-To: <388195@nixpkgs.nixlore.dev>
References: <388195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388195/commits/e63e5560e94c2f9c5334acac0e979bb1103573d6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xloadimage/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xl/xloadimage/package.nix b/pkgs/by-name/xl/xloadimage/package.nix
index cc83ec9b3c74..6a94e3ba6ae8 100644
--- a/pkgs/by-name/xl/xloadimage/package.nix
+++ b/pkgs/by-name/xl/xloadimage/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   libX11,
   libXt,
+  autoreconfHook,
 
   libjpeg ? null,
   libpng ? null,
@@ -35,6 +36,8 @@ stdenv.mkDerivation rec {
     sha256 = "17k518vrdrya5c9dqhpmm4g0h2vlkq1iy87sg2ngzygypbli1xvn";
   };
 
+  nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs =
     [
       libX11
@@ -55,16 +58,19 @@ stdenv.mkDerivation rec {
   # $SOURCE_DATE_EPOCH, but we want to make sure we don't even call these.
   preConfigure = ''
     substituteInPlace build-info \
-      --replace '[ -x /bin/date ]' 'false' \
-      --replace '[ -x /bin/id ]' 'false' \
-      --replace '[ -x /bin/uname ]' 'false' \
-      --replace '[ -x /usr/bin/id ]' 'false'
+      --replace-fail '[ -x /bin/date ]' 'false' \
+      --replace-fail '[ -x /bin/id ]' 'false' \
+      --replace-fail '[ -x /bin/uname ]' 'false' \
+      --replace-fail '[ -x /usr/bin/id ]' 'false'
 
     chmod +x build-info configure
   '';
 
   enableParallelBuilding = true;
 
+  # creating patch would add more complexity
+  env.CFLAGS = "-Wno-implicit-int";
+
   # NOTE: we're not installing the `uufilter` binary; if needed, the standard
   # `uudecode` tool should work just fine.
   installPhase = ''
