From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: Split python module into separate derivation
Date: Fri, 03 Jan 2025 10:20:38 +0000
Message-ID: <370251.rc1901647333@nixpkgs.nixlore.dev>
In-Reply-To: <370251.rc1901221666@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev> <370251.rc1901221666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251#discussion_r1901647333
X-GitHub-Login: tobim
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

I'm not so sure. The last 8 are indeed duplicate, but intrucing a `b2Args_common` indirection would hurt readability and I'd expect them to change very infrequently.
