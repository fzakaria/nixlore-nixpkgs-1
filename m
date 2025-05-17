From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Sat, 17 May 2025 19:13:53 +0000
Message-ID: <399014.rc2094191436@nixpkgs.nixlore.dev>
In-Reply-To: <399014.rc2094086606@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev> <399014.rc2094086606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#discussion_r2094191436
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -767,8 +767,12 @@ stdenvNoCC.mkDerivation {
>        export hardening_unsupported_flags="${concatStringsSep " " ccHardeningUnsupportedFlags}"
>      ''
>  
> +    + optionalString (!targetPlatform.isx86_32) ''

@alyssais  Added a comment. Also, updated commit message somewhat.

@dramforever I think `lib.platforms` is overkill at this stage. 1) It's fundamentally not a platform feature, in the  hardware sense, 2) we only a have a single condition now, we can redesign if we get more, 3) lib.platforms appears to be about compiler platforms IIUC ... if you imagined splitting `x86_64-linux` into `x86_64-linux-fpt` and `x86_64-linux-nofpt` (which I doubt) it would truly be overkill. Rather, let's iterate "quickly" (mass rebuilds are still mass rebuild) with minimally invasive changes and productionize if we still believe it be needed once the dust settles.
