From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add minBrightness option
Date: Tue, 04 Mar 2025 21:26:16 +0000
Message-ID: <386182.rc1980256861@nixpkgs.nixlore.dev>
In-Reply-To: <386182.patch.f7548cccda82@nixpkgs.nixlore.dev>
References: <386182@nixpkgs.nixlore.dev> <386182.patch.f7548cccda82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386182#discussion_r1980256861
X-GitHub-Login: drupol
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

Would it be a good idea to prevent value under 0.1 ?
