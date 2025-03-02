From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 19:07:14 +0000
Message-ID: <385636.rc1976694450@nixpkgs.nixlore.dev>
In-Reply-To: <385636.rc1976693378@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev> <385636.rc1976693378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#discussion_r1976694450
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    hash = "sha256-0+oudxABQxwLHZFueoPkYlofUOzMUSd0dOhRXOdxrcA=";
> +  };
> +  librife-ncnn-vulkan = fetchFromGitHub {
> +    owner = "k4yt3x";
> +    repo = "librife-ncnn-vulkan";
> +    rev = "3f7bcb44f38b2acda6fa5e575a6d12517ac16b94";
> +    hash = "sha256-tlRLUSmPz4H81TGkvcEUsJeQbxi+CRaQhCKmUl0JZi4=";
> +  };

I tried that approach, but it pulls `boost` (recursively) in its [entirety](https://github.com/boostorg/boost/blob/master/.gitmodules), `spdlog` and `ncnn` also - took ages!

https://github.com/k4yt3x/video2x/blob/master/.gitmodules
