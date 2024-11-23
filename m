From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 23 Nov 2024 06:38:06 +0000
Message-ID: <354543.rc1855133530@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1852405793@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1852405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1855133530
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    }:
> +    stdenvNoCC.mkDerivation {
> +      pname = lib.strings.toLower caskName;
> +      version =
> +        if builtins.match "[[:digit:]].*" version != null then
> +          version
> +        else
> +          "0-unstable-" + builtins.head (lib.strings.splitString "T" releaseInfo.published_at);

This would break the consistency among versions of different fonts. And if the upstream does not want to specify some of the individual versions, why do we care about them?
The size does not matter, because there is only one `published_at` in the response.
