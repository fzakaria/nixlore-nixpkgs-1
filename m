From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Fri, 20 Sep 2024 21:04:38 +0000
Message-ID: <339619.rc1769255801@nixpkgs.nixlore.dev>
In-Reply-To: <339619.rc1767814527@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.rc1767814527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1769255801
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -81,6 +83,45 @@ let
> [...]
> +          true
> +          false
> +        ];
> +        configs = attrsets.genAttrs [
> +          "openCVFirst"
> +          "useOpenCVDefaultCuda"
> +          "useTorchDefaultCuda"
> +        ] (trivial.const bools);

Yeah, I got carried away refactoring -- I'll change that part back :)
