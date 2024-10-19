From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: 0.9.1 -> 0.9.3
Date: Sat, 19 Oct 2024 08:24:49 +0000
Message-ID: <349716.rc1807244043@nixpkgs.nixlore.dev>
In-Reply-To: <349716.patch.338743fe3450@nixpkgs.nixlore.dev>
References: <349716@nixpkgs.nixlore.dev> <349716.patch.338743fe3450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349716#discussion_r1807244043
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
> @@ -44,11 +44,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>        lib.licenses.mit
>        lib.licenses.asl20
>      ];
> -    maintainers = [ lib.maintainers.nobbz ];
> +    maintainers = with lib.maintainers; [
> +      nobbz
> +      pmw
> +    ];

I really hate `with`, but if you really have to introduce it, because its used everywhere in nixpkgs already, then please do it everywhere and apply it to `license` as well.

So either:

- remove the use of `with` or
- use it for `license` as well
