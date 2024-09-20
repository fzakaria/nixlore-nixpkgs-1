From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Fri, 20 Sep 2024 01:54:18 +0000
Message-ID: <339619.rc1767814527@nixpkgs.nixlore.dev>
In-Reply-To: <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.patch.7edb29bd29dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1767814527
X-GitHub-Login: SomeoneSerge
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

I'm sorry but I don't see how this is easier to read or write than `{ openCVFirst = bools; ... }` xD
