From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.vllm: 0.8.3 -> 0.9.0.1
Date: Sun, 08 Jun 2025 12:32:22 +0000
Message-ID: <414949.rc2134674128@nixpkgs.nixlore.dev>
In-Reply-To: <414949.patch.1cf4b5ef9fdb@nixpkgs.nixlore.dev>
References: <414949@nixpkgs.nixlore.dev> <414949.patch.1cf4b5ef9fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414949#discussion_r2134674128
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -119,36 +127,42 @@ let
> [...]
> -    buildPhase = ''
> -      rm -rf csrc/cutlass
> -      ln -sf ${cutlass} csrc/cutlass
> -    '';
> +    # vllm-flash-attn normally relies on `git submodule update` to fetch cutlass and composable_kernel
> +    buildPhase =
> +      ''
> +        ls -al

This was meant for debugging. You may remove it now.
