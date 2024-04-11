From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devcontainer: init at 0.58.0
Date: Thu, 11 Apr 2024 15:40:03 +0000
Message-ID: <301313.c2049988199@nixpkgs.nixlore.dev>
In-Reply-To: <301313@nixpkgs.nixlore.dev>
References: <301313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301313#issuecomment-2049988199
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ❯ LANG=c nix run github:Mic92/nixpkgs-review -- pr 301313 --post-result
> $ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/301313/head:refs/nixpkgs-review/1
> $ git worktree add /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs f173d0881eff3b21ebb29a2ef8bedbc106c86ea5
> Preparing worktree (detached HEAD f173d0881eff)
> Updating files: 100% (40890/40890), done.
> HEAD is now at f173d0881eff Merge pull request #303351 from asymmetric/mnt-pkgs
> $ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs nixpkgs-overlays=/tmp/tmpmm7e2izr -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
> $ git merge --no-commit --no-ff 115c17de80d18c081b9699b36fe941173f3857e7
> Automatic merge went well; stopped before committing as requested
> $ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs nixpkgs-overlays=/tmp/tmpmm7e2izr -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
> error:
>        … while evaluating the 'name' attribute of a derivation
> 
>          at «none»:0: (source not available)
> 
>        … from call site
> 
>          at /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:349:9:
> 
>           348|         in
>           349|         lib.strings.sanitizeDerivationName (
>              |         ^
>           350|           if attrs ? name
> 
>        … while calling anonymous lambda
> 
>          at /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs/lib/strings.nix:1192:3:
> 
>          1191|   in
>          1192|   string:
>              |   ^
>          1193|   # First detect the common case of already valid strings, to speed those up
> 
>        … from call site
> 
>          at /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:273:18:
> 
>           272|       version = attrs.version or package.version;
>           273|       baseName = unlessNull name "${safeName}-${version}";
>              |                  ^
>           274|
> 
>        … while calling 'unlessNull'
> 
>          at /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:28:22:
> 
>            27|
>            28|   unlessNull = item: alt:
>              |                      ^
>            29|     if item == null then alt else item;
> 
>        … from call site
> 
>          at /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:271:18:
> 
>           270|       pname = attrs.pname or package.name;
>           271|       safeName = reformatPackageName package.name;
>              |                  ^
>           272|       version = attrs.version or package.version;
> 
>        … while calling 'reformatPackageName'
> 
>          at /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:31:25:
> 
>            30|
>            31|   reformatPackageName = pname:
>              |                         ^
>            32|     let
> 
>        … from call site
> 
>          at /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:269:17:
> 
>           268|     let
>           269|       package = lib.importJSON packageJSON;
>              |                 ^
>           270|       pname = attrs.pname or package.name;
> 
>        … while calling 'importJSON'
> 
>          at /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs/lib/trivial.nix:639:16:
> 
>           638|   */
>           639|   importJSON = path:
>              |                ^
>           640|     builtins.fromJSON (builtins.readFile path);
> 
>        error: cannot build '/nix/store/6xrj98a0bbdij8j206zn2hy4lp3hvy96-source.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
> https://github.com/NixOS/nixpkgs/pull/301313 failed to build: Failed to list packages: nix-env failed with exit code 1
> $ git worktree remove -f /home/bbigras/.cache/nixpkgs-review/pr-301313-5/nixpkgs
> ```
That's the issue I don't really know how to solve with this version because this seems to come from yarn2nix :\

Another thing we could try is to put the package as a nodePackage here? pkgs/development/node-packages

I have not tested it.

Maybe we can fix the version of the first commit to just have the scripts in the correct place?
