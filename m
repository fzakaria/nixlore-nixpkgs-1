From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Sat, 18 May 2024 00:01:50 +0000
Message-ID: <312338.rc1605620531@nixpkgs.nixlore.dev>
In-Reply-To: <312338.rc1605105218@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev> <312338.rc1605105218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#discussion_r1605620531
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +      repo = "picom";
> +      rev = "e7b14886ae644aaa657383f7c4f44be7797fd5f6";
> +      hash = "sha256-YQVp5HicO+jbvCYSY+hjDTnXCU6aS3aCvbux6NFcJ/Y=";
> +    };
> +
> +    buildInputs = previousAttrs.buildInputs ++ [ pcre ];
> +
> +    meta = with lib; {

`previousAttrs.meta` would be wrong, as `meta.position` for example would point at the original package. better to `inherit` only the specific attrs that are needed.
