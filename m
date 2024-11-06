From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] etterna: fix wrapper exec issue
Date: Wed, 06 Nov 2024 06:36:29 +0000
Message-ID: <353956.patch.3589cf4102c1@nixpkgs.nixlore.dev>
In-Reply-To: <353956@nixpkgs.nixlore.dev>
References: <353956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353956/commits/3589cf4102c1936f8e5adebdc84db844aa58d613
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

due to whitespace preceding shebang
---
 pkgs/by-name/et/etterna/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
index 46b22407f39f..0d20628bc97b 100644
--- a/pkgs/by-name/et/etterna/package.nix
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -71,16 +71,16 @@ stdenv.mkDerivation (finalAttrs: {
 
     # wacky insertion of wrapper directly into phase, so that $out is set
     cat > $out/bin/etterna << EOF
-      #!${stdenv.shell}
+    #!${stdenv.shell}
 
-      export ETTERNA_ROOT_DIR="\$HOME/.local/share/etterna"
-      export ETTERNA_ADDITIONAL_ROOT_DIRS="$out/share/etterna"
+    export ETTERNA_ROOT_DIR="\$HOME/.local/share/etterna"
+    export ETTERNA_ADDITIONAL_ROOT_DIRS="$out/share/etterna"
 
-      echo "HOME: \$HOME"
-      echo "PWD: \$(pwd)"
-      echo "ETTERNA_ADDITIONAL_ROOT_DIRS: \$ETTERNA_ADDITIONAL_ROOT_DIRS"
+    echo "HOME: \$HOME"
+    echo "PWD: \$(pwd)"
+    echo "ETTERNA_ADDITIONAL_ROOT_DIRS: \$ETTERNA_ADDITIONAL_ROOT_DIRS"
 
-      exec $out/bin/etterna-unwrapped "\$@"
+    exec $out/bin/etterna-unwrapped "\$@"
     EOF
 
     chmod +x $out/bin/etterna
