From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 16 Nov 2024 17:17:48 +0000
Message-ID: <354535.c2480672427@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2480672427
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because my comments are naturally not on the right lines, when they didn't change, here's what I tested with:

```patch
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index dc5c29fcb733..147a030ac139 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -169,6 +169,7 @@ rec {
 
   stage2Init = writeScript "vm-run-stage2" ''
     #! ${bash}/bin/sh
+    set -euo pipefail
     source /build/xchg/saved-env
     if [ -f "''${NIX_ATTRS_SH_FILE-}" ]; then
       source "$NIX_ATTRS_SH_FILE"
@@ -183,7 +184,6 @@ rec {
     export NIX_BUILD_TOP=/tmp
     export TMPDIR=/tmp
     export PATH=/empty
-    out="$1"
     cd "$NIX_BUILD_TOP"
 
     if ! test -e /bin/sh; then
@@ -240,10 +240,6 @@ rec {
 
 
   vmRunCommand = qemuCommand: writeText "vm-run" ''
-    if [ -f "''${NIX_ATTRS_SH_FILE-}" ]; then
-      source "$NIX_ATTRS_SH_FILE"
-    fi
-    source $stdenv/setup
     export > saved-env
 
     PATH=${coreutils}/bin
@@ -271,8 +267,6 @@ rec {
     ${qemuCommand}
     EOF
 
-    mkdir -p -m 0700 $out
-
     chmod +x ./run-vm
     source ./run-vm
```

Removing the mkdir line is, what I was not sure about. Not sure about why it is needed in the first place, that is.
