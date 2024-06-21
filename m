From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krun: init at 0-unstable-2024-06-18
Date: Fri, 21 Jun 2024 18:25:47 +0000
Message-ID: <321359.rc1649302777@nixpkgs.nixlore.dev>
In-Reply-To: <321359.rc1649174981@nixpkgs.nixlore.dev>
References: <321359@nixpkgs.nixlore.dev> <321359.rc1649174981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321359#discussion_r1649302777
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krun/package.nix b/pkgs/by-name/kr/krun/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit (finalAttrs) src;
> +    hash = "sha256-efJvEpmSBTrShOc9fwmn2TqC1zYx5WO4LH/6JQtIErA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook

Is `finalAttrs` really that important here? We don't use anything except `finalAttrs.src` which [does not work better than `rec`](https://github.com/NixOS/nixpkgs/issues/310373)
