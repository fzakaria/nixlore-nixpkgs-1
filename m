From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] fdm: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:39 +0000
Message-ID: <600993.patch.13b5d60a60f8@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/13b5d60a60f8004ff1dcc2fd3dc6ea9594ee968b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdm/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fd/fdm/package.nix b/pkgs/by-name/fd/fdm/package.nix
index d6af884afe1c..f594bfa583c8 100644
--- a/pkgs/by-name/fd/fdm/package.nix
+++ b/pkgs/by-name/fd/fdm/package.nix
@@ -8,6 +8,7 @@
   zlib,
   flex,
   bison,
+  gawk,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,13 +22,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Gqpz+N1ELU5jQpPJAG9s8J9UHWOJNhkT+s7+xuQazd0=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    flex
+    bison
+  ];
   buildInputs = [
     openssl
     tdb
     zlib
-    flex
-    bison
+    gawk # Shebang of fdm-sanitize
   ];
 
   postInstall = ''
