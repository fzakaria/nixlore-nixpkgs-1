From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gmapR: fix build
Date: Fri, 07 Mar 2025 10:11:18 +0000
Message-ID: <387133.rc1984798331@nixpkgs.nixlore.dev>
In-Reply-To: <387133.rc1980858984@nixpkgs.nixlore.dev>
References: <387133@nixpkgs.nixlore.dev> <387133.rc1980858984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387133#discussion_r1984798331
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1066,6 +1066,15 @@ let
> [...]
>      });
>  
> +    gmapR = old.gmapR.overrideAttrs (attrs: {
> +      env = (attrs.env or { }) // {
> +        # Avoid incompatible pointer type error
> +        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE +
> +          " -Wno-implicit-function-declaration" +
> +          " -Wno-incompatible-pointer-types";

No there's no technical issue, just stylistic preference. I was kinda on the fence about it.
