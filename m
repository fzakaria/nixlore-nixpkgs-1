From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Tue, 30 Apr 2024 12:13:06 +0000
Message-ID: <302759.rc1584695575@nixpkgs.nixlore.dev>
In-Reply-To: <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1584695575
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -1,76 +1,149 @@
> [...]
> +      license = "Apache-2.0";
> +      mainProgram = "playwright";
> +      maintainers = with lib.maintainers; [ kalekseev ];
> +      platforms = nodejs.meta.platforms;
> +    };
> +  };
> +
> +  driver = stdenv.mkDerivation {

please use the `finalAttrs` pattern to help user override the version/src.
