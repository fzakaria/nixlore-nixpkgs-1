From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 4.8.1 -> 5.0.0
Date: Tue, 24 Dec 2024 02:05:53 +0000
Message-ID: <367238.c2560537824@nixpkgs.nixlore.dev>
In-Reply-To: <367238@nixpkgs.nixlore.dev>
References: <367238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367238#issuecomment-2560537824
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `updateScript` doesn't eval which then breaks the `updateScript` fetcher for the `nixpkgs-update` bot.
>
> ```
> $ nix-shell maintainers/scripts/update.nix --argstr package darktable
> error:
>        … while calling the 'derivationStrict' builtin
>          at <nix/derivation-internal.nix>:34:12:
>            33|
>            34|   strict = derivationStrict drvAttrs;
>              |            ^
>            35|
> 
>        … while evaluating derivation 'nixpkgs-update-script'
>          whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7
> 
>        … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
>          at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:261:3:
>           260|   '';
>           261|   shellHook = ''
>              |   ^
>           262|     unset shellHook # do not contaminate nested shells
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: function 'anonymous lambda' called with unexpected argument 'rev-prefix'
>        at /home/zowoq/nixpkgs/pkgs/by-name/ni/nix-update/nix-update-script.nix:6:1:
>             5|
>             6| {
>              | ^
>             7|   attrPath ? null,
> ```
Ill try to fix it
