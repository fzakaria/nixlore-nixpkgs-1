From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sun, 08 Jun 2025 21:13:28 +0000
Message-ID: <412589.c2954278684@nixpkgs.nixlore.dev>
In-Reply-To: <412589@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#issuecomment-2954278684
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After this commit, I'm getting this error when building the system:
> 
> ```
> error: collision between `/nix/store/spz13nxqzn36vy4xdwyrj1n4alfvkw4l-vimplugin-telescope-fzf-native.nvim-2025-03-12/README.md' and `/nix/store/862s3n6ax7b84syggc56w84l2dxkwzga-prettier-3.5.3/README.md'
> ```
> 
> What should we do in this cases? Delete `README.md` explicitly from `$out` in one of the two packages or both?

`/nix/store/862s3n6ax7b84syggc56w84l2dxkwzga-prettier-3.5.3/README.md` is the _Prettier_ readme, so if anything it should be removed from vimPlugins.telescope-fzf-native-nvim.
