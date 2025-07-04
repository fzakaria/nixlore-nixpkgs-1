From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Implement debugging breakpoint hooks
Date: Fri, 04 Jul 2025 15:22:48 +0000
Message-ID: <422066.rc2185651370@nixpkgs.nixlore.dev>
In-Reply-To: <422066.rc2182617711@nixpkgs.nixlore.dev>
References: <422066@nixpkgs.nixlore.dev> <422066.rc2182617711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422066#discussion_r2185651370
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
> @@ -25,13 +27,19 @@ python3Packages.buildPythonApplication {
>      setuptools
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace test_driver/debug.py \
> +      --replace-fail "@attach@" "${breakpointHook.attach}"

For me, the current approach was sufficient because I only iterated on this by `nix-build`ing the package (and was kinda "packager-brained" by patching sources when store-path references are needed).

So, while your solution is definitely cleaner, I don't see a strong reason to do so.

Hence, I'm fine with either option.
