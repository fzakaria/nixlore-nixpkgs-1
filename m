From: "langsjo" <roylangsjo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rmw: add `gettext` to buildInputs for Darwin
Date: Wed, 07 May 2025 13:41:16 +0000
Message-ID: <404929.patch.b748223eacba@nixpkgs.nixlore.dev>
In-Reply-To: <404929@nixpkgs.nixlore.dev>
References: <404929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404929/commits/b748223eacbac2cc57aa9eed43ef3dd3ac866d4e
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmw/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmw/package.nix b/pkgs/by-name/rm/rmw/package.nix
index 67834a1d65f6..84f5f602f0d0 100644
--- a/pkgs/by-name/rm/rmw/package.nix
+++ b/pkgs/by-name/rm/rmw/package.nix
@@ -6,6 +6,7 @@
   ninja,
   pkg-config,
   ncurses,
+  gettext,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,7 +29,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     ncurses
-  ];
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin gettext;
 
   # The subproject "canfigger" has asan and ubsan enabled by default, disable it here
   mesonFlags = [
