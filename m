From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] libepoxy: use lib.mesonBool and lib.mesonOption
Date: Thu, 14 Nov 2024 21:25:53 +0000
Message-ID: <356004.patch.31669664e434@nixpkgs.nixlore.dev>
In-Reply-To: <356004@nixpkgs.nixlore.dev>
References: <356004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356004/commits/31669664e434210c6fca05076a4e3871ab56ca9b
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libepoxy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libepoxy/default.nix b/pkgs/development/libraries/libepoxy/default.nix
index d83a8daf6a78..d0a2d385d8f6 100644
--- a/pkgs/development/libraries/libepoxy/default.nix
+++ b/pkgs/development/libraries/libepoxy/default.nix
@@ -74,10 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   mesonFlags = [
-    "-Degl=${if ((waylandSupport || x11Support) && !stdenv.hostPlatform.isDarwin) then "yes" else "no"}"
-    "-Dglx=${if x11Support then "yes" else "no"}"
-    "-Dtests=${lib.boolToString finalAttrs.finalPackage.doCheck}"
-    "-Dx11=${lib.boolToString x11Support}"
+    (lib.mesonOption "egl" (if ((waylandSupport || x11Support) && !stdenv.hostPlatform.isDarwin) then "yes" else "no"))
+    (lib.mesonOption "glx" (if x11Support then "yes" else "no"))
+    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
+    (lib.mesonBool "x11" x11Support)
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString (
