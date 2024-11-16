From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pkgs/development/tools/parsing/antlr: remove unused builder.sh
Date: Sat, 16 Nov 2024 03:07:49 +0000
Message-ID: <356338.patch.e5df692413be@nixpkgs.nixlore.dev>
In-Reply-To: <356338@nixpkgs.nixlore.dev>
References: <356338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356338/commits/e5df692413be17dbcde085f8e89bfd1f9d9c20d7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oversight in a17311a33e57fe4b3bea6621a9a06e5d004158ba.

(cherry picked from commit a763b9c781207209c1df288d0f5529394dbeff53)
---
 .../tools/parsing/antlr/builder.sh            | 24 -------------------
 1 file changed, 24 deletions(-)
 delete mode 100644 pkgs/development/tools/parsing/antlr/builder.sh

diff --git a/pkgs/development/tools/parsing/antlr/builder.sh b/pkgs/development/tools/parsing/antlr/builder.sh
deleted file mode 100644
index c1d20845e6bf..000000000000
--- a/pkgs/development/tools/parsing/antlr/builder.sh
+++ /dev/null
@@ -1,24 +0,0 @@
-if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; elif [ -f .attrs.sh ]; then . .attrs.sh; fi
-source $stdenv/setup
-
-tar zxvf $src
-cd antlr-*
-cd lib
-
-mkdir -p $out/lib/antlr
-mkdir -p $out/bin
-
-cp *.jar $out/lib/antlr
-
-classpath=""
-for jar in $out/lib/antlr/*.jar; do
-  classpath="$classpath:$jar"
-done
-
-cat > $out/bin/antlr <<EOF
-#! $SHELL
-
-$jre/bin/java -cp $classpath -Xms200M -Xmx400M org.antlr.Tool \$*
-EOF
-
-chmod u+x $out/bin/antlr
