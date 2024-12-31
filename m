From: "ryanofsky" <ryanofsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/nixos symlink no longer works on nixos-unstable-small
Date: Tue, 31 Dec 2024 16:00:21 +0000
Message-ID: <350036.c2566557131@nixpkgs.nixlore.dev>
In-Reply-To: <350036@nixpkgs.nixlore.dev>
References: <350036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350036#issuecomment-2566557131
X-GitHub-Login: ryanofsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing a similar error, and the simplest workaround I found to fix it was to stop using the `readFileType` builtin:
```diff
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -60,7 +60,7 @@ in
     :::
   */
   pathType =
-    builtins.readFileType or
+    #builtins.readFileType or
     # Nix <2.14 compatibility shim
     (path:
       if ! pathExists path
```
---

It took some work to bisect this and track it down, but the error is caused by nix commit https://github.com/NixOS/nix/commit/83c067c0fa0cc5a2dca440e5c986afe40b163802 which happened between nix 2.19 and nix 2.20 and changed behavior of `builtins.readFileType` to throw an error if any leading components of a path it is passed are symlinks.

So if `builtins.readFileType "/some/file/path"` is called, it may throw errors like `error: path '/some/file' is a symlink` or `error: path '/some' is a symlink` if the parent paths are symlinks.

In my case, the error happens because my nixpkgs path uses symlinks and
`builtins.readFileType` throws when it is called from `pathType` called from `pathIsRegularFile` called from `readCommitFromFile` called from `pathIsGitRepo` called from `revisionWithDefault` while trying to evaluate `system.nixos.revision`.

The easiest way I found to reproduce it was to run:
```bash
export NIXOS_CONFIG=<path to normal nixos configuration >
export NIX_PATH=nixpkgs=<nixpkgs path where path contains symlinks>
nix-instantiate --eval '<nixpkgs/nixos>' -A config.system.nixos.revision --show-trace
```
with nixpkgs https://github.com/NixOS/nixpkgs/commit/6c04557835ebfd0fa90dd5037b7422a9d4300a81 or later. The bug started in that commit because of the transition from nix_2_18 to nix_2_24 there in pkgs/tools/package-management/nix/default.nix.

Complete error output
```nix
error:
       … while calling anonymous lambda

         at /run/mount/chainssd-2/nixpkgs/lib/attrsets.nix:1205:18:

         1204|         mapAttrs
         1205|           (name: value:
             |                  ^
         1206|             if isAttrs value && cond value

       … from call site

         at /run/mount/chainssd-2/nixpkgs/lib/attrsets.nix:1208:18:

         1207|             then recurse (path ++ [ name ]) value
         1208|             else f (path ++ [ name ]) value);
             |                  ^
         1209|     in

       … while calling anonymous lambda

         at /run/mount/chainssd-2/nixpkgs/lib/modules.nix:254:72:

          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the option `system.nixos.revision':

       … while calling anonymous lambda

         at /run/mount/chainssd-2/nixpkgs/lib/modules.nix:841:19:

          840|           # Avoid sorting if we don't have to.
          841|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          842|           then sortProperties defs''.values

       … from call site

         at /run/mount/chainssd-2/nixpkgs/nixos/modules/misc/version.nix:88:19:

           87|         type = types.nullOr types.str;
           88|         default = trivial.revisionWithDefault null;
             |                   ^
           89|         description = "The Git revision from which this NixOS configuration was built.";

       … while calling 'revisionWithDefault'

         at /run/mount/chainssd-2/nixpkgs/lib/trivial.nix:447:5:

          446|   revisionWithDefault =
          447|     default:
             |     ^
          448|     let

       … from call site

         at /run/mount/chainssd-2/nixpkgs/lib/trivial.nix:451:11:

          450|       gitRepo      = "${toString ./..}/.git";
          451|     in if lib.pathIsGitRepo gitRepo
             |           ^
          452|        then lib.commitIdFromGitRepo gitRepo

       … while calling 'pathIsGitRepo'

         at /run/mount/chainssd-2/nixpkgs/lib/sources.nix:153:19:

          152|
          153|   pathIsGitRepo = path: (_commitIdFromGitRepoOrError path)?value;
             |                   ^
          154|

       … from call site

         at /run/mount/chainssd-2/nixpkgs/lib/sources.nix:153:26:

          152|
          153|   pathIsGitRepo = path: (_commitIdFromGitRepoOrError path)?value;
             |                          ^
          154|

       … while calling 'readCommitFromFile'

         at /run/mount/chainssd-2/nixpkgs/lib/sources.nix:171:36:

          170|   _commitIdFromGitRepoOrError =
          171|     let readCommitFromFile = file: path:
             |                                    ^
          172|         let fileName       = path + "/${file}";

       … from call site

         at /run/mount/chainssd-2/nixpkgs/lib/sources.nix:194:20:

          193|
          194|            else if pathIsRegularFile fileName
             |                    ^
          195|            # Sometimes git stores the commitId directly in the file but

       … while calling 'pathIsRegularFile'

         at /run/mount/chainssd-2/nixpkgs/lib/filesystem.nix:147:23:

          146|   */
          147|   pathIsRegularFile = path:
             |                       ^
          148|     pathExists path && pathType path == "regular";

       error: path '/run/mount/chainssd-2/nixpkgs/.git' is a symlink
```
