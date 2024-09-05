From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add support for more assemblers in pwntools
Date: Thu, 05 Sep 2024 01:40:59 +0000
Message-ID: <339556.rc1744694595@nixpkgs.nixlore.dev>
In-Reply-To: <339556.patch.e929f2c97bfb@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev> <339556.patch.e929f2c97bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556#discussion_r1744694595
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -26,10 +26,35 @@
> [...]
> +  withArm ? false,
> +  withI386 ? false,
> +  withM68k ? false,
> +  withMsp430 ? false,
> +  withPowerpc ? false,
> +  withRiscv32 ? false,
> +  withRiscv64 ? false,
> +  withS390 ? false,

```suggestion
  pkgsCross,
  withAarch64 ? !withAllFeatures,
  withAvr ? !withAllFeatures,
  withAmd64 ? !withAllFeatures,
  withArm ? !withAllFeatures,
  withI386 ? !withAllFeatures,
  withM68k ? !withAllFeatures,
  withMsp430 ? !withAllFeatures,
  withPowerpc ? !withAllFeatures,
  withRiscv32 ? !withAllFeatures,
  withRiscv64 ? !withAllFeatures,
  withS390 ? !withAllFeatures,
  withAllFeatures? false,
```

Maybe like this?
