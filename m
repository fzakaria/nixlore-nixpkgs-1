From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 20:50:34 +0000
Message-ID: <406740.rc2101141739@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2095822829@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2095822829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101141739
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/static.nix b/pkgs/development/cuda-modules/db/static.nix
> @@ -0,0 +1,82 @@
> +let
> +  columnar = import ./columnar.nix;

IMHO yes, I'd rather see this more fully use the module system and take

```nix
{ config, lib, ...}:
```

and re-use other modules that way. (I think it's okay if `static.nix` is static with respect to the module system evaluation rather than something that can be imported stand-alone.)
