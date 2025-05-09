From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slang: disable pcre module
Date: Fri, 09 May 2025 22:26:35 +0000
Message-ID: <405722.patch.ca250b2e9d44@nixpkgs.nixlore.dev>
In-Reply-To: <405722@nixpkgs.nixlore.dev>
References: <405722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405722/commits/ca250b2e9d44ee4f9fd4f04423d36a0c42b0c33d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both Debian [1] and Fedora [2] did this change a while ago.
`pcre` 1.x is deprecated and should not be used.

[1] https://salsa.debian.org/debian/slang2/-/commit/8d9223409e45b5aee65e7278635daa1fcc880429
[2] https://src.fedoraproject.org/rpms/slang/blob/rawhide/f/slang.spec#_124
---
 pkgs/by-name/sl/slang/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slang/package.nix b/pkgs/by-name/sl/slang/package.nix
index aa21473271cf..a72855654ceb 100644
--- a/pkgs/by-name/sl/slang/package.nix
+++ b/pkgs/by-name/sl/slang/package.nix
@@ -5,7 +5,6 @@
   libiconv,
   libpng,
   ncurses,
-  pcre,
   readline,
   zlib,
   writeScript,
@@ -36,7 +35,7 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
-    "--with-pcre=${pcre.dev}"
+    "--without-pcre"
     "--with-png=${libpng.dev}"
     "--with-readline=${readline.dev}"
     "--with-z=${zlib.dev}"
@@ -44,7 +43,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libpng
-    pcre
     readline
     zlib
   ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ libiconv ];
