From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 5.0.6 -> 5.0.7
Date: Sat, 15 Feb 2025 22:09:28 +0000
Message-ID: <382365.rc1957199698@nixpkgs.nixlore.dev>
In-Reply-To: <382365.patch.2019d6efebf1@nixpkgs.nixlore.dev>
References: <382365@nixpkgs.nixlore.dev> <382365.patch.2019d6efebf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382365#discussion_r1957199698
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -83,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>      USER = "nixbld";
>      HOSTNAME = "localhost";
>      SOURCE_DATE_EPOCH = "0";
> +    NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
>    };

Hmm maybe separate this so that the reproducibility related comment above will be more accurate?

```suggestion
  };
  # TODO: Comment why is that needed?
  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
```
