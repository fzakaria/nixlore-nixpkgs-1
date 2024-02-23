From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: use unaliased rm in default fixup
Date: Fri, 23 Feb 2024 06:02:46 +0000
Message-ID: <290775.patch.c101440e1c7e@nixpkgs.nixlore.dev>
In-Reply-To: <290775@nixpkgs.nixlore.dev>
References: <290775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290775/commits/c101440e1c7e77ece0ba63345f82eb7ac1f220ca
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `genericBuild` interactively from a nix-shell, a bare `rm` without
could be aliased to `rm -i`, which would cause a prompt to the user. This is a
pretty common alias.

Same would hold for cp, mv, etc.
---
 pkgs/build-support/setup-hooks/strip.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index ce41e6ea0562..06426810eb05 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -87,7 +87,7 @@ stripDirs() {
         # be stripped, so ignore specifically this code.
         [[ "$exit_code" = 123 || -z "$exit_code" ]] || (cat "$striperr" 1>&2 && exit 1)
 
-        rm "$striperr"
+        \rm "$striperr"
         # 'strip' does not normally preserve archive index in .a files.
         # This usually causes linking failures against static libs like:
         #   ld: ...-i686-w64-mingw32-stage-final-gcc-13.0.0-lib/i686-w64-mingw32/lib/libstdc++.dll.a:
