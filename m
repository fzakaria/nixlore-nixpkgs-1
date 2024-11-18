From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tasks: remove obsolete tty-backgrounds-combine.sh file
Date: Mon, 18 Nov 2024 18:52:07 +0000
Message-ID: <357053.patch.d63aa1ddbebc@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053/commits/d63aa1ddbebc3d9f533b63309d5ef8ce84b82b62
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have been removed in
82e1d0c8b1b82345703caaf69afe94a809586e63.
---
 .../modules/tasks/tty-backgrounds-combine.sh  | 32 -------------------
 1 file changed, 32 deletions(-)
 delete mode 100644 nixos/modules/tasks/tty-backgrounds-combine.sh

diff --git a/nixos/modules/tasks/tty-backgrounds-combine.sh b/nixos/modules/tasks/tty-backgrounds-combine.sh
deleted file mode 100644
index 55c3a1ebfa8a..000000000000
--- a/nixos/modules/tasks/tty-backgrounds-combine.sh
+++ /dev/null
@@ -1,32 +0,0 @@
-source $stdenv/setup
-
-ttys=($ttys)
-themes=($themes)
-
-mkdir -p $out
-
-defaultName=$(cd $default && ls | grep -v default)
-echo $defaultName
-ln -s $default/$defaultName $out/$defaultName
-ln -s $defaultName $out/default
-
-for ((n = 0; n < ${#ttys[*]}; n++)); do
-    tty=${ttys[$n]}
-    theme=${themes[$n]}
-
-    echo "TTY $tty -> $theme"
-
-    if [ "$theme" != default ]; then
-        themeName=$(cd $theme && ls | grep -v default)
-        ln -sfn $theme/$themeName $out/$themeName
-    else
-        themeName=default
-    fi
-
-    if test -e $out/$tty; then
-        echo "Multiple themes defined for the same TTY!"
-        exit 1
-    fi
-
-    ln -sfn $themeName $out/$tty
-done
