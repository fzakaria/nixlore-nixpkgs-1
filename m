From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "less: Fix withSecure regression"
Date: Mon, 04 Nov 2024 11:00:47 +0000
Message-ID: <353629.patch.6df0b10df690@nixpkgs.nixlore.dev>
In-Reply-To: <353629@nixpkgs.nixlore.dev>
References: <353629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353629/commits/6df0b10df6903be10245355ef35dd8435084bd95
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/less/package.nix | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
index 452944aa9a75..ba57f5460ccd 100644
--- a/pkgs/by-name/le/less/package.nix
+++ b/pkgs/by-name/le/less/package.nix
@@ -1,8 +1,6 @@
 {
   lib,
   fetchurl,
-  fetchpatch,
-  autoreconfHook,
   ncurses,
   pcre2,
   stdenv,
@@ -24,23 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KBn1VWTYbVQqu+yv2C/2HoGaPuyWf6o2zT5o8VlqRLg=";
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
