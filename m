From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: remove withFish flag completely
Date: Wed, 05 Mar 2025 19:40:55 +0000
Message-ID: <387013.rc1982083273@nixpkgs.nixlore.dev>
In-Reply-To: <387013.rc1981813821@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev> <387013.rc1981813821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013#discussion_r1982083273
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
> @@ -75,12 +72,11 @@ buildGoModule rec {
> [...]
> -    ''
> -    + lib.optionalString withFish ''
> +
>        # Install fish script
>        install -Dm755 $src/scripts/assume.fish $out/share/assume.fish
>        substituteInPlace $out/share/assume.fish \
> -        --replace /bin/fish ${fish}/bin/fish
> +        --replace-fail "#!/bin/fish" "#!/usr/bin/env fish"

Meh, `/usr/bin/env` only exists if `config.environment.usrbinenv` (hidden as internal) [is not null](https://github.com/NixOS/nixpkgs/blob/a99d0352de4e053b0880a8b891be98c91ea4912e/nixos/modules/system/activation/activation-script.nix#L254).

Obviously that config option is set by default, but nothing would prevent someone from setting it to an empty string for testing purposes, which would break this package. I think we should code defensively and rely on user environment as less as possible.
