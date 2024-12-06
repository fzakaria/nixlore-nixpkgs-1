From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos-rebuild-ng: improve documentation
Date: Fri, 06 Dec 2024 14:10:10 +0000
Message-ID: <361750.rc1873398392@nixpkgs.nixlore.dev>
In-Reply-To: <361750.rc1870886063@nixpkgs.nixlore.dev>
References: <361750@nixpkgs.nixlore.dev> <361750.rc1870886063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361750#discussion_r1873398392
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
> @@ -39,15 +52,23 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    + lib.optionalString withShellCompletion ''
> +      installShellCompletion --cmd ${executable} \
> +        --bash <(shtab --shell bash nixos_rebuild.get_main_parser) \
> +        --zsh <(shtab --shell zsh nixos_rebuild.get_main_parser)
>      ''
>      + lib.optionalString withNgSuffix ''
> -      mv $out/bin/nixos-rebuild $out/bin/nixos-rebuild-ng
> +      mv $out/bin/nixos-rebuild $out/bin/${executable}

`nixos-rebuild-ng` is supposed to be temporary. Once everything is finished and `nixos-rebuild` is removed from nixpkgs, I want `nixos-rebuild-ng` to just be called `nixos-rebuild`.

My next PR will implement the module changes that will point `config.system.build.nixos-rebuild` to `nixos-rebuild-ng` if the user set `system.rebuild.enableNg` to `true`. In this case we will set `withNgPrefix` to `false` so the binary is just `nixos-rebuild` and everything work as expect.
