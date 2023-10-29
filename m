From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nuitka: 1.1.5 -> 1.8.4
Date: Sun, 29 Oct 2023 04:37:00 +0000
Message-ID: <264023.rc1375367299@nixpkgs.nixlore.dev>
In-Reply-To: <264023.rc1375366851@nixpkgs.nixlore.dev>
References: <264023@nixpkgs.nixlore.dev> <264023.rc1375366851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264023#discussion_r1375367299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
> @@ -1,44 +1,37 @@
> [...]
> +    hash = "sha256-spa3V9KEjqmwnHSuxLLIu9hJk5PrRwNyOw72sfxBVKo=";
>    };
>  
> -  nativeCheckInputs = [ vmprof ];
> -  nativeBuildInputs = [ scons ];
> -  propagatedBuildInputs = [ chrpath ];
> +  nativeCheckInputs = [ ccache ordered-set ];
> +  nativeBuildInputs = [ setuptools ];

i didn't think that they should go into the propagatedBuildInputs as they are just build time and not runtime dependencies and there is no propagatedNativeBuildInputs list so figured it is just up to the caller to add them to the nativeBuildInputs, if needed.
