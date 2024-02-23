From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_20: init at 2.20.5; nixVersions.unstable: 2.19 -> 2.20
Date: Fri, 23 Feb 2024 00:04:28 +0000
Message-ID: <285264.c1960538576@nixpkgs.nixlore.dev>
In-Reply-To: <285264@nixpkgs.nixlore.dev>
References: <285264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285264#issuecomment-1960538576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did we encounter the next issue.... :notlikethis:

```
Running lib/tests/filesystem.sh
trace: warning: buildVimPluginFrom2Nix is deprecated: use buildVimPlugin instead
trace: warning: tryEval failed at: vimUtils.vimWithRC
tests ok
trace: warning: pkgs.writers.makeDataWriter is deprecated. Use pkgs.writeTextFile.
Running lib/tests/sources.sh
trace: warning: tryEval failed at: yabai
tests ok
Running lib/fileset/tests.sh
error:
       … from call site
         at «string»:11:3:
           10|   with lib.fileset;
           11|  (toSource { root = ./.; fileset = gitTrackedWith { } ./.; })
             |   ^

       … while calling 'toSource'
         at /build/lib/fileset/default.nix:338:14:
          337|   */
          338|   toSource = {
             |              ^
          339|     /*

       … from call site
         at /build/lib/fileset/default.nix:371:22:
          370|       filesetFilesystemRoot = (splitRoot fileset._internalBase).root;
          371|       sourceFilter = _toSourceFilter fileset;
             |                      ^
          372|     in

       … while calling '_toSourceFilter'
         at /build/lib/fileset/internal.nix:396:21:
          395|   # Type: fileset -> (String -> String -> Bool)
          396|   _toSourceFilter = fileset:
             |                     ^
          397|     let

       … from call site
         at /build/lib/fileset/internal.nix:400:14:
          399|       # which has the effect that they aren't included in the result
          400|       tree = _normaliseTreeFilter fileset._internalBase fileset._internalTree;
             |              ^
          401|

       … while calling '_normaliseTreeFilter'
         at /build/lib/fileset/internal.nix:272:32:
          271|   */
          272|   _normaliseTreeFilter = path: tree:
             |                                ^
          273|     if tree == "directory" || isAttrs tree then

       … from call site
         at /build/lib/fileset/internal.nix:867:8:
          866|     _create localPath
          867|       (recurse storePath);
             |        ^
          868|

       … while calling 'recurse'
         at /build/lib/fileset/internal.nix:858:17:
          857|     let
          858|       recurse = focusedStorePath:
             |                 ^
          859|         mapAttrs (name: type:

       error: access to path '/' is forbidden because it is not under Git control; maybe you should 'git add' it to the repository '/build/tmp.6dIU8Y46cx/work/shallow'?
test case at lib/fileset/tests.sh:1450 failed: toSource { root = ./.; fileset = gitTrackedWith { } ./.; } failed to evaluate, but it was expected to succeed
error: builder for '/nix/store/bgv903fhcl3zmc261hcvn1n2zsb3fi4p-nixpkgs-lib-tests-nix-2.20.3.drv' failed with exit code 1;
```

> nix should run those tests
> We did, but our Nixpkgs pin lagged behind the fileset additions. Fix in [NixOS/nix#9900](https://github.com/NixOS/nix/pull/9900)

Could this be added with priority, please? Otherwise 2.21 might be a similar odyssey
