From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] less: 668->678
Date: Wed, 21 May 2025 11:47:43 +0000
Message-ID: <409382.patch.cd6083885b0d@nixpkgs.nixlore.dev>
In-Reply-To: <409382@nixpkgs.nixlore.dev>
References: <409382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409382/commits/cd6083885b0dbd72aa2eed4b8b935ebf86209736
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/less/package.nix | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
index 758e65fd4daf..3fa7a26a03ef 100644
--- a/pkgs/by-name/le/less/package.nix
+++ b/pkgs/by-name/le/less/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "less";
-  version = "668";
+  version = "678";
 
   # `less` is provided by the following sources:
   # - meta.homepage
@@ -21,26 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
   # homepage, and only those not marked as beta.
   src = fetchurl {
     url = "https://www.greenwoodsoftware.com/less/less-${finalAttrs.version}.tar.gz";
-    hash = "sha256-KBn1VWTYbVQqu+yv2C/2HoGaPuyWf6o2zT5o8VlqRLg=";
+    hash = "sha256-TAhTZPMCgpDTRkffJ/VgGMNl3EwAkqt9507Y/okBT+c=";
   };
 
-  patches = [
-    (fetchpatch {
-      # Fix configure parameters --with-secure=no and --without-secure.
-      url = "https://github.com/gwsw/less/commit/8fff6c56bfc833528b31ebdaee871f65fbe342b1.patch";
-      hash = "sha256-XV5XufivNWWLGeIpaP04YQPWcxIUKYYEINdT+eEx+WA=";
-      includes = [
-        "configure.ac"
-      ];
-    })
-  ];
-
-  # Need `autoreconfHook` since we patch `configure.ac`.
-  # TODO: Remove the `configure.ac` patch and `autoreconfHook` next release
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
   buildInputs = [
     ncurses
     pcre2
