From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aprx: fix build with gcc 14
Date: Sun, 09 Mar 2025 22:40:34 +0000
Message-ID: <388549.patch.fb482d73c85e@nixpkgs.nixlore.dev>
In-Reply-To: <388549@nixpkgs.nixlore.dev>
References: <388549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388549/commits/fb482d73c85eef57154f74347f4a471e0f2bd525
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aprx/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
index 6981e074aeed..85185873b0ba 100644
--- a/pkgs/by-name/ap/aprx/package.nix
+++ b/pkgs/by-name/ap/aprx/package.nix
@@ -18,13 +18,11 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ perl ];
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      "-fcommon"
-      "-O2"
-    ]
-    ++ lib.optional stdenv.cc.isClang "-Wno-error=implicit-int"
-  );
+  env.NIX_CFLAGS_COMPILE = toString ([
+    "-fcommon"
+    "-O2"
+    "-Wno-implicit-int" # clang, gcc 14
+  ]);
 
   configureFlags = [
     "--with-erlangstorage"
