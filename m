From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Implement debugging breakpoint hooks
Date: Thu, 03 Jul 2025 12:05:56 +0000
Message-ID: <422066.rc2182617711@nixpkgs.nixlore.dev>
In-Reply-To: <422066.patch.d6b326d6590f@nixpkgs.nixlore.dev>
References: <422066@nixpkgs.nixlore.dev> <422066.patch.d6b326d6590f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422066#discussion_r2182617711
X-GitHub-Login: tfc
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

instead of text-patching this, we could make the test driver parameter accept some kind of `--debug-hook ${breakpointHook.attach}` string and then use that in the `Debug` constructor. Not sure if overkill but not doing text patching might be nice and then it's also clear that the whole debug object is useless without this parameter.
