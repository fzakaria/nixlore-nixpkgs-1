From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 14:38:10 +0000
Message-ID: <406740.rc2124067724@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124067724
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix
> @@ -0,0 +1,91 @@
> [...]
> +        license_path = lib.mkDefault null;
> +      }
> +      {
> +        shortName = {
> +          "CUDA Toolkit" = 1;
> +          "${legacy.shortName}" = 1;
> +          "${generic.shortName}" = 1;
> +          "MIT" = 1;

Any reason valid Nix attribute names are quoted rather than left as raw symbols?
```suggestion
          ${legacy.shortName} = 1;
          ${generic.shortName} = 1;
          MIT = 1;
```
