From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] epic: 2.0.1 -> 3.0
Date: Fri, 18 Oct 2024 13:09:02 +0000
Message-ID: <349535.patch.23142ecd11ac@nixpkgs.nixlore.dev>
In-Reply-To: <349535@nixpkgs.nixlore.dev>
References: <349535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349535/commits/23142ecd11ac992c176e09624694606343391932
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epic5/package.nix | 43 ++++++++++++-------------------
 1 file changed, 17 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ep/epic5/package.nix b/pkgs/by-name/ep/epic5/package.nix
index 349ae8c0c834..a73b64043b5c 100644
--- a/pkgs/by-name/ep/epic5/package.nix
+++ b/pkgs/by-name/ep/epic5/package.nix
@@ -1,60 +1,51 @@
 {
   lib,
   stdenv,
+  ruby,
   fetchurl,
   openssl,
   ncurses,
   libiconv,
   tcl,
-  coreutils,
-  fetchpatch,
   libxcrypt,
+  perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "epic5";
-  version = "2.0.1";
+  version = "3.0";
 
   src = fetchurl {
-    url = "http://ftp.epicsol.org/pub/epic/EPIC5-PRODUCTION/${pname}-${version}.tar.xz";
-    sha256 = "1ap73d5f4vccxjaaq249zh981z85106vvqmxfm4plvy76b40y9jm";
+    url = "https://ftp.epicsol.org/pub/epic/EPIC5-PRODUCTION/epic5-${finalAttrs.version}.tar.xz";
+    hash = "sha256-ltRzUME6PZkBnaDmoEsMf4Datt26WQvMZ527iswXeaE=";
   };
 
-  # Darwin needs libiconv, tcl; while Linux build don't
   buildInputs =
     [
       openssl
       ncurses
       libxcrypt
+      ruby
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       libiconv
       tcl
     ];
 
-  patches = [
-    (fetchpatch {
-      url = "https://sources.debian.net/data/main/e/epic5/2.0.1-1/debian/patches/openssl-1.1.patch";
-      sha256 = "03bpsyv1sr5icajs2qkdvv8nnn6rz6yvvj7pgiq8gz9sbp6siyfv";
-    })
-  ];
-
   configureFlags = [
-    "--disable-debug"
     "--with-ipv6"
   ];
 
-  postConfigure = ''
-    substituteInPlace bsdinstall \
-      --replace /bin/cp ${coreutils}/bin/cp \
-      --replace /bin/rm ${coreutils}/bin/rm \
-      --replace /bin/chmod ${coreutils}/bin/chmod \
-  '';
+  nativeBuildInputs = [
+    perl
+  ];
 
-  meta = with lib; {
-    homepage = "http://epicsol.org";
+  meta = {
+    homepage = "https://epicsol.org";
     description = "IRC client that offers a great ircII interface";
-    license = licenses.bsd3;
-    maintainers = [ ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "epic5";
   };
-}
+})
