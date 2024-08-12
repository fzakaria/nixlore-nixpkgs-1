From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 12 Aug 2024 06:31:23 +0000
Message-ID: <329721.rc1713222544@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952629@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1713222544
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +            --prefix PATH : "$xar/bin" \
> +            --suffix PATH : "$libxslt/bin" \
> +            --add-flags -- \
> +            --add-flags "$src/xar/test/run-all.py"
> +        '';
> +  };
> +
> +  passthru.updateScript = gitUpdater { };

`meta.homepage` takes precedence over `src`.

Interface:
https://github.com/NixOS/nixpkgs/blob/ab16e260852059740a6ee5d87a506cf918735bc1/pkgs/common-updater/git-updater.nix#L14-L16

Implementation:
https://github.com/NixOS/nixpkgs/blob/164d4463dfeda1c15594e72e60a2c7e80962aa7c/pkgs/common-updater/scripts/list-git-tags#L41-L46

Not sure if gitUpdater is documented in Nixpkgs manual though, ^F didn’t give any results (but perhaps I was looking in the wrong place).

That said, thanks for pointing that out, I’ve added `updateScript` and completely forgot to test that it actually works. Probably needs `rev-prefix` because tags are prefixed with `xar-`.
