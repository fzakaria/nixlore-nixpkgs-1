From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Mon, 28 Jul 2025 12:10:54 +0000
Message-ID: <417132.c3126944138@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3126944138
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron 

1. The main difference between these two is that `enableFakechroot = true` uses proot while the other does not:

```nix
            if enableFakechroot then
              ''
                proot -r $PWD/old_out ${bind-paths} --pwd=/ fakeroot bash -e -c '
                  if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
                  source $stdenv/setup
                  eval "$fakeRootCommands"
                  tar \
                    --sort name \
                    --exclude=./dev \
                    --exclude=./proc \
                    --exclude=./sys \
                    --exclude=.${builtins.storeDir} \
                    --numeric-owner --mtime "@$SOURCE_DATE_EPOCH" \
                    --hard-dereference \
                    -cf $out/layer.tar .
                '
              ''
            else
              ''
                fakeroot bash -e -c '
                  if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
                  source $stdenv/setup
                  cd old_out
                  eval "$fakeRootCommands"
                  tar \
                    --sort name \
                    --numeric-owner --mtime "@$SOURCE_DATE_EPOCH" \
                    --hard-dereference \
                    -cf $out/layer.tar .
                '
              ''
```

2. Seems the `$NIX_BUILD_TOP` directory doesn't exist.
3. and therefore is not accessible.
4. `export is a shell builtin`.

Adding a `mkdir -p $NIX_BUILD_TOP` above the `source $stdenv/setup` seems to solve it. Does that make sense? In that case I can prepare a PR, good thing is that then we do not need to touch the generic builder.

Alternatively add it to `bind-paths` and exclude (which it probably should be anyways):
```
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 14b952424ca0..de4a466b4882 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -1048,6 +1048,7 @@ rec {
           "/dev/"
           "/proc/"
           "/sys/"
+          "$NIX_BUILD_TOP"
           "${builtins.storeDir}/"
           "$out/layer.tar"
         ]
@@ -1085,6 +1086,7 @@ rec {
                     --exclude=./proc \
                     --exclude=./sys \
                     --exclude=.${builtins.storeDir} \
+                    --exclude=.$NIX_BUILD_TOP \
                     --numeric-owner --mtime "@$SOURCE_DATE_EPOCH" \
                     --hard-dereference \
                     -cf $out/layer.tar .
```
