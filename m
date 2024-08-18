From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sun, 18 Aug 2024 04:21:04 +0000
Message-ID: <328544.c2295105152@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#issuecomment-2295105152
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only now I noticed the code duplication (sorry for my lack of concentration). I wish we could avoid it, as I doubt we'd ever need to modify yarn packages' manual pages and binaries installation (based on `jq` parsing of `package.json`) differently from other npm packages.
> 
> Perhaps we can make this `yarnInstallHook` essentially run `npmInstallHook` with `dontNpmPrune`, and then run `yarn install --production=true`? Also, note how in principal you should mention (somehow) all variables inherited from `npmInstallHook` such as `npmPackFlags`, `npmFlags` which are also used by the new hook you add.

One thing I still need to figure out is if we maybe need to use `yarn pack` instead of `npm pack` (to be able to pass yarn flags reliably to all yarn* hooks), the installation of executables and manuals will probably stay the same. 

If we are to share code between `npmInstallHook` and `yarnInstallHook`, we should probably not just inherit and instead be explicit in structuring the code in a way that screams "this code is used by more than just npmInstallHook".

> Another option would be to remove the `npm prune` command from `npmInstallHook`, and add an `npmPruneHook`. Then we should do something like this:
> 
> ```diff
> diff --git i/pkgs/build-support/node/build-npm-package/default.nix w/pkgs/build-support/node/build-npm-package/default.nix
> index 4bcbf3f14f2f..ca5df6f0f372 100644
> --- i/pkgs/build-support/node/build-npm-package/default.nix
> +++ w/pkgs/build-support/node/build-npm-package/default.nix
> @@ -55,6 +55,8 @@
>  , npmBuildHook ? null
>    # Custom npmInstallHook
>  , npmInstallHook ? null
> +  # Custom npmPruneHook
> +, npmPruneHook ? null
>  , ...
>  } @ args:
>  
> @@ -74,6 +76,7 @@ stdenv.mkDerivation (args // {
>        (if npmConfigHook != null then npmConfigHook else npmHooks.npmConfigHook)
>        (if npmBuildHook != null then npmBuildHook else npmHooks.npmBuildHook)
>        (if npmInstallHook != null then npmInstallHook else npmHooks.npmInstallHook)
> +      (if npmPruneHook != null then npmPruneHook else npmHooks.npmPruneHook)
>        nodejs.python
>      ]
>      ++ lib.optionals stdenv.isDarwin [ cctools ];
> ```
> 
> And add `npmPruneHook` manually to expressions that use `npmInstallHook` directly.
> 
> What do you think?

You know how sometimes it feels more like you are discovering a solution rather than creating it?
Now that you mention it, it seems clear to me that there's a problem with `npmInstallHook`:
The behavior of pruning should be in a separate hook, probably called `npmFixupHook`, so it matches with a phase. "fixing" this is not vital to this PR though. (A draft: https://github.com/NixOS/nixpkgs/pull/335504)

Maybe we can create a "shared" set of these functions (`installNodeMan`, `wrapNodePrograms` or something to that effect?), use them in `yarnInstallHook`, create a `yarnFixupHook` too.
At first I was skeptical of making changes to `npmInstallHook` in this PR, but if I make it easily revertible (separate commit), it should be fine.

By now each hook would be tiny, and very specific, which is good I think. But there will be too many hooks for it to be reasonable for normal usage, I see a `buildYarnPackage` in the future..
