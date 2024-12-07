From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] calibre: format
Date: Sat, 07 Dec 2024 23:47:08 +0000
Message-ID: <362977.patch.7900bf099019@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/7900bf09901987c9fb66fe802a315cd4ff25cb7c
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 3b6a79d86fdb..4f473cafa838 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
       ps:
       with ps;
       [
-        (apsw.overrideAttrs (oldAttrs: {
+        (apsw.overrideAttrs (_oldAttrs: {
           setupPyBuildFlags = [ "--enable=load_extension" ];
         }))
         beautifulsoup4
@@ -138,10 +138,10 @@ stdenv.mkDerivation (finalAttrs: {
             # does not support by simply omitting qtwebengine.
             pyqt6-webengine
           ]
-      ++ lib.optional (unrarSupport) unrardll
+      ++ lib.optional unrarSupport unrardll
     ))
     xdg-utils
-  ] ++ lib.optional (speechSupport) speechd-minimal;
+  ] ++ lib.optional speechSupport speechd-minimal;
 
   installPhase = ''
     runHook preInstall
