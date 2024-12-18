From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Wed, 18 Dec 2024 10:55:16 +0000
Message-ID: <355232.rc1890036574@nixpkgs.nixlore.dev>
In-Reply-To: <355232.rc1885833789@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.rc1885833789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1890036574
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-sdk_8/package.nix b/pkgs/by-name/id/ida-sdk_8/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      description = "SDK for the IDA decompiler and disassembler";
> +      homepage = "https://hex-rays.com";
> +      license = with lib.licenses; [ unfree ];
> +      platforms = with lib.platforms; linux ++ darwin ++ windows;

Rather than `linux ++ darwin ++ windows` I think it would be better to add architecture-based contraints. IDA supports only `x86` and `x86_64`.
