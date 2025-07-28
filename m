From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaktc: init at 0.23.5
Date: Mon, 28 Jul 2025 21:09:05 +0000
Message-ID: <420832.rc2237869761@nixpkgs.nixlore.dev>
In-Reply-To: <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
References: <420832@nixpkgs.nixlore.dev> <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420832#discussion_r2237869761
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaktc/package.nix b/pkgs/by-name/mf/mfaktc/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    tag = "${finalAttrs.version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-NUcRd+WvmRjXC7rfOKFw4mue7V9oobsy/OTHHEoaiHo=";
> +  };
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [
> +    cudatoolkit

All new projects should use the CUDA redistributables available in [`cudaPackages`](https://search.nixos.org/packages?channel=unstable&type=packages&query=cudaPackages) in place of [`cudaPackages.cudatoolkit`](https://search.nixos.org/packages?channel=unstable&type=packages&query=cudaPackages.cudatoolkit), as they are much easier to maintain and update. (as mentioned in `doc/languages-frameworks/cuda.section.md`), also these should be in buildInputs?
