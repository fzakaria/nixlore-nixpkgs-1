From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Wed, 25 Dec 2024 21:37:35 +0000
Message-ID: <368177.c2562004889@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#issuecomment-2562004889
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If having the commits separate is easier to handle for you that's fine but I'd prefer one treewide commit in the end and GH struggles quite a lot once you're past a dozen commits or so.

:+1:

> Could you commit the script itself to nixpkgs too for future reference?  [...]

I'm tracking a lot of the migration scripts i've written in https://github.com/NixOS/nixpkgs/issues/346453 and plan to put this one there as well if it gets merged. I don't consider this script rigorous enough to commit to `/maintainers/scripts`, since it relies on not commiting changes that don't work rather than ensuring every change attempt is successfull. As such it mainly migrates low-hanging fruit.

> I've had a look at it generally LGTM apart from depending on src.tag as @GaetanLepage mentioned. It doesn't look like there's too many instances but the correct/better thing to do is to just depend on ${version} or define a new tag reference to use in both places.

This change is essentially undoing https://github.com/NixOS/nixpkgs/pull/338301 in favor of `src.tag`. `src.rev` would already fail if `src` is overriden with a local path, something i frequently do when writing patches.

If we want to migrate away from `src.*` then a lint in https://github.com/nix-community/nixpkgs-lint would make sense. It should IMO be run in CI in a "don't introduce any new lint errors" mode.

> Why is this not needed? Doesn't a FOD only detectably change if name or hash are changed?

What i've learned from https://noogle.dev/f/pkgs/invalidateFetcherByDrvHash is that even if the `outPath` of FODs are fully determined by `name` and `outputHash`, the `drvPath` is still free to change. `drvPath` is essentially a hash of the build steps and inputs.
I should however _also_ ensure that `outPath` is unchanged. I'll add that and re-run it for about the same amout of time. :+1:

> It'd be incorrect but at least eval. Missing attr errors are impossible to catch IIRC which makes them super annoying to deal with.

Would a migration to something like `changelog = if finalAttrs.src?tag then ... else null;` make sense, or should we go through the about 60+ cases manually in this PR?
