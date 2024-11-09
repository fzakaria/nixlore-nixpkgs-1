From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 15:18:24 +0000
Message-ID: <354543.rc1835430075@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835323324@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835323324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835430075
X-GitHub-Login: r-vdp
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

I meant that we remove the code for the old derivation altogether, we add the new derivations, and we add a symlinkJoin with all of them as the replacement for the old package.
