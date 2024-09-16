From: "Reinis Taukulis" <reinis.taukulis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovimRequireCheckHook: Fix dependency list
Date: Mon, 16 Sep 2024 08:48:07 +0000
Message-ID: <342240.patch.b8581496dfb6@nixpkgs.nixlore.dev>
In-Reply-To: <342240@nixpkgs.nixlore.dev>
References: <342240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342240/commits/b8581496dfb668d839e879c8e17393d44b726887
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the first space in $dependencies was subsituted.

https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion
> ${parameter/pattern/string}
> ${parameter//pattern/string}
> ${parameter/#pattern/string}
> ${parameter/%pattern/string}
>     ...
>     In the first form above, only the first match is replaced. If
>     there are two slashes separating parameter and pattern (the second form
>     above), all matches of pattern are replaced with string.
---
 .../editors/vim/plugins/neovim-require-check-hook.sh            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
index e901e4fd2774..c207a58e4f49 100644
--- a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
+++ b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
@@ -10,7 +10,7 @@ neovimRequireCheckHook () {
 		# editorconfig-checker-disable
         export HOME="$TMPDIR"
         @nvimBinary@ -es --headless -n -u NONE -i NONE --clean -V1 \
-            --cmd "set rtp+=$out,${dependencies/ /,}" \
+            --cmd "set rtp+=$out,${dependencies// /,}" \
             --cmd "lua require('$nvimRequireCheck')"
     fi
 }
