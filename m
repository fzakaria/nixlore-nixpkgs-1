From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaktc: init at 0.23.5
Date: Mon, 28 Jul 2025 21:10:33 +0000
Message-ID: <420832.rc2237872020@nixpkgs.nixlore.dev>
In-Reply-To: <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
References: <420832@nixpkgs.nixlore.dev> <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420832#discussion_r2237872020
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaktc/package.nix b/pkgs/by-name/mf/mfaktc/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [
> +    cudatoolkit
> +    cudaPackages.cuda_cudart
> +    autoAddDriverRunpath
> +  ];
> +
> +  sourceRoot = "${finalAttrs.src.name}/src";

Or simply use `makeFlags = [ "-C" "src" ]`
