From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ctranslate2: respect cudaSupport
Date: Wed, 22 Jul 2026 18:39:51 +0000
Message-ID: <398840.rc3632860643@nixpkgs.nixlore.dev>
In-Reply-To: <398840.rc3623531829@nixpkgs.nixlore.dev>
References: <398840@nixpkgs.nixlore.dev> <398840.rc3623531829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398840#discussion_r3632860643
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
> @@ -16,10 +16,24 @@
> [...]
> +  ctranslate2-cpp' =
> +    if !cudaSupport then
> +      ctranslate2-cpp
> +    else
> +      ctranslate2-cpp.override {
> +        withCUDA = true;
> +        withCuDNN = true;
> +      };

Done
