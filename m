From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naev: fix the build after luajit update
Date: Tue, 18 Mar 2025 21:05:35 +0000
Message-ID: <391082.patch.f768c2db63b8@nixpkgs.nixlore.dev>
In-Reply-To: <391082@nixpkgs.nixlore.dev>
References: <391082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391082/commits/f768c2db63b80d9f208bb5cc03a11342b4365c59
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `staging-next` `naev` fails the build as:

    ../src/lutf8lib.c: In function 'Lutf8_codepoint':
    ../src/lutf8lib.c:421:22: error: 'INT_MAX' undeclared (first use in this function)
      421 |   if (pose - posi >= INT_MAX)  /* (lua_Integer -> int) overflow? */
          |                      ^~~~~~~

It started after commit a69699eff "luajit_2_1: 2.1.1713773202 -> 2.1.1741730670"
which exposed missing include. It's already fixed upstream, but the change is
a bit invasive. Let's settle on header injection.
---
 pkgs/by-name/na/naev/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/na/naev/package.nix b/pkgs/by-name/na/naev/package.nix
index 9f52a1b623cb..e94414ba8bc2 100644
--- a/pkgs/by-name/na/naev/package.nix
+++ b/pkgs/by-name/na/naev/package.nix
@@ -77,6 +77,12 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs --build dat/outfits/bioship/generate.py utils/build/*.py utils/*.py
+
+    # Add a missing include to fix the build against luajit-2.1.1741730670.
+    # Otherwise the build fails as:
+    #   src/lutf8lib.c:421:22: error: 'INT_MAX' undeclared (first use in this function)
+    # TODO: drop after 0.12.3 release
+    sed -i '1i#include <limits.h>' src/lutf8lib.c
   '';
 
   meta = {
