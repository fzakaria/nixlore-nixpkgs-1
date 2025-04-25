From: "PhoqueEberlue" <PhoqueEberlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Fri, 25 Apr 2025 08:44:54 +0000
Message-ID: <384975.rc2059825659@nixpkgs.nixlore.dev>
In-Reply-To: <384975.rc2055433603@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.rc2055433603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2059825659
X-GitHub-Login: PhoqueEberlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  inherit enableSimgrid;
> +  inherit enableMPI;
> +  inherit enableCUDA;
> +
> +  src = fetchzip {
> +    url = "https://files.inria.fr/starpu/starpu-${finalAttrs.version}/starpu-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-6AjQr+2nSJ/uYjJ6II4vJgxj5nHuvlsLvPGZZv/cU8M=";

Thanks a lot for the feedback, it seems to have fixed the issue!
`tar` was not needed as a dependency.
