From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 18:41:36 +0000
Message-ID: <354543.rc1835485820@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835323324@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835323324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835485820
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

I don't know what Hydra actually do to build the cache. But if it was overwhelmed by the old package, which fetched only one GiB or two of tarballs, it must had made a huge number of random compositions on the overridable font choices. For the new package set, however, you can just mix the fonts in any manners as for other packages. Specifying font members and building a dedicated mono-derivation, lightweight or not, is quite redundant.
