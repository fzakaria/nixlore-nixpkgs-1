From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 17:36:03 +0000
Message-ID: <354543.rc1835477238@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835323324@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835323324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835477238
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

No... Even if we manage to make such a mono-package, either it can't share the interface with its predecessor, or it shares the defeat as well -- difficulty to be built by Hydra due to its too many variants. On the other hand, the user may choose all the fonts by just appending the whole package set to their "fonts" or "packages" list.
