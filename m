From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 21:09:57 +0000
Message-ID: <406740.rc2138773015@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.1a098ce362ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2138773015
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix
> @@ -0,0 +1,92 @@
> [...]
> +          "linux-x86_64" = unit;
> +          "windows-x86_64" = unit;
> +        };
> +        fromNvidia = {
> +          "source" = listToSetOfStr lib.platforms.all;
> +          "linux-aarch64"."aarch64-linux" = unit;
> +          "linux-ppc64le"."powerpc64le-linux" = unit;
> +          "linux-all" = listToSetOfStr lib.platforms.linux;

I'd recommend restricting these to just `linux` platforms, or even further (e.g., no MIPS or RISC-V).
