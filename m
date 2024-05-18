From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wildcard: init at 0.3.3
Date: Sat, 18 May 2024 04:54:22 +0000
Message-ID: <312389.rc1605674491@nixpkgs.nixlore.dev>
In-Reply-To: <312389.patch.9da0212bad67@nixpkgs.nixlore.dev>
References: <312389@nixpkgs.nixlore.dev> <312389.patch.9da0212bad67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312389#discussion_r1605674491
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wildcard/package.nix b/pkgs/by-name/wi/wildcard/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-RWEUS7WA/mKCjHLUvkdzsHGg9xQrEVGnvqncBTy1U8c=";
> +  };
> +
> +  nativeBuildInputs = [

`nativeBuildInputs` means the architecture of the package is the same of the architecture of the build environment, which should be packages that are only available in build time. `buildInputs` are packages (that should be) available at runtime, but they are not simply listed as dependencies, and whether it can become the final runtime dependencies is determined by whether the result has a relationship (linking, including path, etc) with it.

See https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies
