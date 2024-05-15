From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 15 May 2024 08:33:32 +0000
Message-ID: <311770.rc1601194048@nixpkgs.nixlore.dev>
In-Reply-To: <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev> <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#discussion_r1601194048
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
> @@ -29,12 +30,17 @@ tcl.mkTclDerivation rec {
> [...]
>    ];
>  
>    postPatch = ''
>      sed -i "s,/bin/stty,$(type -p stty),g" configure.in
>    '';
>  
> +  # software doesn't support clang16 yet...
> +  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";

Has this been reported upstream?
