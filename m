From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: remove withFish flag completely
Date: Wed, 05 Mar 2025 17:54:16 +0000
Message-ID: <387013.rc1981899948@nixpkgs.nixlore.dev>
In-Reply-To: <387013.rc1981813821@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev> <387013.rc1981813821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013#discussion_r1981899948
X-GitHub-Login: ambroisie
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

Even NixOS has `/usr/bin/env`, we can expect it to be available on every distro.

It doesn't matter which `env` is used, we really only use it to avoid adding `fish` to the closure.
