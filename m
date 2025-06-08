From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.vllm: 0.8.3 -> 0.9.0.1
Date: Sun, 08 Jun 2025 12:46:23 +0000
Message-ID: <414949.rc2134681828@nixpkgs.nixlore.dev>
In-Reply-To: <414949.rc2134674128@nixpkgs.nixlore.dev>
References: <414949@nixpkgs.nixlore.dev> <414949.rc2134674128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414949#discussion_r2134681828
X-GitHub-Login: conroy-cheers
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

Done, thanks
