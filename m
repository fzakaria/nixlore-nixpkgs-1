From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cfitsio: fix cross build for FreeBSD
Date: Thu, 06 Mar 2025 06:13:19 +0000
Message-ID: <387505.patch.16a4d9cc0f47@nixpkgs.nixlore.dev>
In-Reply-To: <387505@nixpkgs.nixlore.dev>
References: <387505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387505/commits/16a4d9cc0f471877480062b7384c744b0e8d83c3
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfitsio/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index 3cc37833a80b..d2b6324d92c4 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -31,6 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-reentrant"
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
+    # concerning. upstream defines XOPEN_SOURCE=700 which makes FreeBSD very insistent on
+    # not showing us gethostbyname()
+    NIX_CFLAGS_COMPILE = "-D__BSD_VISIBLE=1";
+  };
+
   hardeningDisable = [ "format" ];
 
   # Shared-only build
@@ -58,6 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
       xbreak
       hjones2199
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.unix;
   };
 })
