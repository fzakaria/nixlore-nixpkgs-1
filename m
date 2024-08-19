From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] hwinfo: move HWINFO_VERSION to makeFlags
Date: Mon, 19 Aug 2024 20:37:01 +0000
Message-ID: <335909.patch.08b1bc538cb6@nixpkgs.nixlore.dev>
In-Reply-To: <335909@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909/commits/08b1bc538cb693a6f3fd8d5a583fc64a366ab03c
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index 940127507824..1c993148695e 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -30,11 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # VERSION and changelog are usually generated using Git
-    # unless HWINFO_VERSION is defined (see Makefile)
-    export HWINFO_VERSION="${finalAttrs.version}"
-    sed -i 's|^\(TARGETS\s*=.*\)\<changelog\>\(.*\)$|\1\2|g' Makefile
-
     substituteInPlace Makefile --replace "/sbin" "/bin" --replace "/usr/" "/"
     substituteInPlace src/isdn/cdb/Makefile --replace "lex isdn_cdb.lex" "flex isdn_cdb.lex"
     substituteInPlace hwinfo.pc.in --replace "prefix=/usr" "prefix=$out"
@@ -54,7 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
     fi
   '';
 
-  makeFlags = [ "LIBDIR=/lib" ];
+  makeFlags = [
+    "LIBDIR=/lib"
+    "HWINFO_VERSION=${finalAttrs.version}"
+  ];
 
   installFlags = [ "DESTDIR=$(out)" ];
 
