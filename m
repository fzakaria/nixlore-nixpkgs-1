From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Fri, 01 Dec 2023 10:01:02 +0000
Message-ID: <269767.rc1411875568@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1411480827@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1411480827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1411875568
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/package.nix b/pkgs/by-name/ha/haredo/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    scdoc
> +  ];
> +
> +  preBuild = ''
> +    HARECACHE="$(mktemp -d --tmpdir harecache.XXXXXXXX)"
> +    export HARECACHE
> +    export PREFIX=${builtins.placeholder "out"}
> +  '';

I thought of putting it there, but this is specific for `Hare` programs. `haredo` may be built with `Hare`, but it's not restricted to it.

Moreover, setting `HARECACHE` was once on [hare's setup hook](https://github.com/NixOS/nixpkgs/blob/3771eeacc933d214af98474db7c4dcf15607ead5/pkgs/development/compilers/hare/setup-hook.sh), but was removed by its previous maintainer with the following explanation at [this commit](https://github.com/NixOS/nixpkgs/commit/a0165ee168c2f945b367261164e657b43956c7f2):

>    hare: do not set HARECACHE on the setup hook
>                                                                                                    
>    HARECACHE is an object cache, usually populated to speedup recompilation. It
>    does not make much sense to include it on a setup hook.
