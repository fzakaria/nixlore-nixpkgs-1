From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Mon, 11 Nov 2024 13:44:21 +0000
Message-ID: <354543.rc1836696631@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835323324@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835323324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1836696631
X-GitHub-Login: doronbehar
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

I agree with @rc-zb in this topic. I'll only add that if someone really wants to get all the fonts they can use Nix code to simply take all `attrValues` of `nerd-fonts`.
