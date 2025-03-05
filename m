From: "BlueskyFR" <BlueskyFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add minBrightness option
Date: Wed, 05 Mar 2025 08:27:27 +0000
Message-ID: <386182.rc1980919445@nixpkgs.nixlore.dev>
In-Reply-To: <386182.rc1980256861@nixpkgs.nixlore.dev>
References: <386182@nixpkgs.nixlore.dev> <386182.rc1980256861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386182#discussion_r1980919445
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -63,13 +72,14 @@ in
> [...]
>          [
>            {
>              keys = [ 224 ];
>              events = [ "key" ];
> -            # Use minimum brightness 0.1 so the display won't go totally black.
> -            command = "${light} -N 0.1 && ${light} -U ${step}";
> +            # -N is used to ensure that value >= minBrightness
> +            command = "${light} -N ${minBrightness} && ${light} -U ${step}";

Well isn't the `types.numbers.between 0 100` made for that?
