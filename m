From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 14:29:48 +0000
Message-ID: <354543.rc1835410983@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835323324@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835323324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835410983
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    };
> +in
> +
> +builtins.listToAttrs (
> +  map (font: lib.attrsets.nameValuePair font.attrName (makeNerdFont font)) (
> +    lib.trivial.importJSON ./fonts.json
> +  )
> +)

I don't think bundling different fonts together (as in the legacy `nerdfonts`) is a good idea. They have different origins, different descriptions, different licenses and different tarballs. I.e. they have nothing to do with one another except that they live and get patched in the same [repo](https://github.com/ryanoasis/nerd-fonts/). Should we agglomerate them together, we would have to bundle many of the `kdePackages` together too, which is so meaningless as well as impractical.
