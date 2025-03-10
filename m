From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] xdg-desktop-portal: 1.18.4 -> 1.20.0
Date: Mon, 10 Mar 2025 17:29:08 +0000
Message-ID: <387894.rc1987734772@nixpkgs.nixlore.dev>
In-Reply-To: <387894.rc1987705975@nixpkgs.nixlore.dev>
References: <387894@nixpkgs.nixlore.dev> <387894.rc1987705975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387894#discussion_r1987734772
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -165,42 +160,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        installedTests = nixosTests.installed-tests.xdg-desktop-portal;
>  
>        validate-icon = runCommand "test-icon-validation" { } ''
> -        ${finalAttrs.finalPackage}/libexec/xdg-desktop-portal-validate-icon --sandbox 512 512 ${../../../applications/audio/zynaddsubfx/ZynLogo.svg} > "$out"
> +        ${finalAttrs.finalPackage}/libexec/xdg-desktop-portal-validate-icon --ruleset=desktop --sandbox --path=${../../../applications/audio/zynaddsubfx/ZynLogo.svg} > "$out"
>          grep format=svg "$out"
>        '';
>      };

Yeah, tests failing are how I noticed it in the first place. I think we're fine here.
