From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] squeak: migrate to by-name, use finalAttrs, inline let bindings
Date: Wed, 02 Dec 2026 14:52:19 +0000
Message-ID: <591381.rc4771434384@nixpkgs.nixlore.dev>
In-Reply-To: <591381.patch.e3f360c37e70@nixpkgs.nixlore.dev>
References: <591381@nixpkgs.nixlore.dev> <591381.patch.e3f360c37e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591381#discussion_r4771434384
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202145219.QOukX5OKWk3TQcNiubkZ05blfvprZiB33BN7TEZHAfQ@z>

> diff --git a/pkgs/by-name/sq/squeak/package.nix b/pkgs/by-name/sq/squeak/package.nix
> @@ -30,74 +30,69 @@
> [...]
> +    rev = finalAttrs.squeakVmVersionRelease;
> +    hash = nullableOr (args.squeakVmHash or null) "sha256-rNJn5ya+7ggC21MpwSrl2ByJDjVycONKHADboH7dQLM=";
>    };
>    imageSrc =
>      let
> -      squeakImageName = "Squeak${squeakVersionBase}-${squeakImageVersion}-${toString bits}bit";
> +      squeakImageName = "Squeak${finalAttrs.squeakVersionBase}-${finalAttrs.squeakImageVersion}-${toString finalAttrs.bits}bit";
>      in

 something we can move up to the rest of the definitions
