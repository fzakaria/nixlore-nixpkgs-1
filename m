From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 18:05:52 +0000
Message-ID: <419337.rc2257914164@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2257914164
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -3,38 +3,30 @@
> [...]
> +    rev = "85cc21e94af590a267c1c7a47020d9b420f8a033";
> +    hash = "sha256-nc0ls1xKYq80mwPeOQpUI62x7ClBhaXaDGazoXdKFbg=";
> +    leaveDotGit = true;
> +    deepClone = true;
> +    postFetch = ''
> +      cd "$out"
> +      mkdir .nix-files
> +      git rev-parse --short HEAD > .nix-files/REV_SHORT

The length of `git rev-parse --short` is not stable and will dynamically increase as the repository grows.

Upstream is currently using `git describe --abbrev=12`[^1] for this, so we would want to use `git rev-parse --short=12 HEAD` here.

Technically, this still isn't perfectly stable because `git` will add additional chars as needed in order to ensure a unique object on collisions, but "at least 12 chars" is more than enough for a repository the size of `gn`. 

[^1]: https://gn.googlesource.com/gn/+/85cc21e94af590a267c1c7a47020d9b420f8a033/build/gen.py#250
