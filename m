From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-reader: fix the build with GCC14
Date: Sun, 30 Mar 2025 17:59:09 +0000
Message-ID: <394687.patch.2dfdbc1d423d@nixpkgs.nixlore.dev>
In-Reply-To: <394687@nixpkgs.nixlore.dev>
References: <394687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394687/commits/2dfdbc1d423d31c8b9ef1b963ec84408852a3298
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-reader/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gu/guile-reader/package.nix b/pkgs/by-name/gu/guile-reader/package.nix
index 1f2dae51f886..8dc4a06fe080 100644
--- a/pkgs/by-name/gu/guile-reader/package.nix
+++ b/pkgs/by-name/gu/guile-reader/package.nix
@@ -28,13 +28,10 @@ stdenv.mkDerivation rec {
     libffi
   ];
 
-  env =
-    {
-      GUILE_SITE = "${guile-lib}/${guile.siteDir}";
-    }
-    // lib.optionalAttrs stdenv.cc.isClang {
-      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-    };
+  env = {
+    GUILE_SITE = "${guile-lib}/${guile.siteDir}";
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
 
   configureFlags = [ "--with-guilemoduledir=$(out)/${guile.siteDir}" ];
 
