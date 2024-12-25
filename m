From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Wed, 25 Dec 2024 20:38:31 +0000
Message-ID: <368177.r2522658994@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#pullrequestreview-2522658994
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If having the commits separate is easier to handle for you that's fine but I'd prefer one treewide commit in the end and GH struggles quite a lot once you're past a dozen commits or so.

Could you commit the script itself to nixpkgs too for future reference? The code itself will be dead right after this PR because there should be no instances left but parts of this could be re-used for similar refactors. I don't know if there's a collection point for these but if there isn't, there should be one. I think there was an issue about reproducible treewides already.

I've had a look at it generally LGTM apart from depending on `src.tag` as @GaetanLepage mentioned.  
It doesn't look like there's too many instances but the correct/better thing to do is to just depend on `${version}` or define a new `tag` reference to use in both places.

> ```shell
>         # test if src build, this check the FOD hash
>         # not needed since the drvPath is unchanged
>         #if ! nix-build . -A "$attrpath".src --check ; then
>         #    >&2 echo "src doesn't build"
>         #    git diff | delta --paging=never
>         #    (set -x; git restore "$fname")
>         #    continue
>         #fi
> ```

Why is this not needed? Doesn't a FOD only detectably change if name or hash are changed?

> If src is overridden to use a `rev` then the url would be incorrect anyway

It'd be incorrect but at least eval. Missing attr errors are impossible to catch IIRC which makes them super annoying to deal with.
