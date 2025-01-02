From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: Split python module into separate derivation
Date: Thu, 02 Jan 2025 20:07:24 +0000
Message-ID: <370251.rc1901221666@nixpkgs.nixlore.dev>
In-Reply-To: <370251.patch.564ca09a2798@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev> <370251.patch.564ca09a2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251#discussion_r1901221666
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/python.nix b/pkgs/development/libraries/boost/python.nix
> @@ -0,0 +1,100 @@
> [...]
> +    "variant=release"
> +    "debug-symbols=off"
> +    "threading=multi"
> +    "link=${if stdenv.hostPlatform.isStatic then "static" else "shared"}"
> +    "runtime-link=${if stdenv.hostPlatform.isStatic then "static" else "shared"}"
> +  ]
> +    ++ lib.optional (toolset != null) "toolset=${toolset}"
> +  );

Would be nice to avoid duplication here.
