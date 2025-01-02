From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: Split python module into separate derivation
Date: Thu, 02 Jan 2025 20:07:14 +0000
Message-ID: <370251.rc1901221555@nixpkgs.nixlore.dev>
In-Reply-To: <370251.patch.564ca09a2798@nixpkgs.nixlore.dev>
References: <370251@nixpkgs.nixlore.dev> <370251.patch.564ca09a2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370251#discussion_r1901221555
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/python.nix b/pkgs/development/libraries/boost/python.nix
> @@ -0,0 +1,100 @@
> [...]
> +    "runtime-link=${if stdenv.hostPlatform.isStatic then "static" else "shared"}"
> +  ]
> +    ++ lib.optional (toolset != null) "toolset=${toolset}"
> +  );
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "boost.python";
> +  inherit (boost) version src meta;

IIRC `inherit`ing `meta` is a bit of a footgun because of some weird fields; might want to scope this to only the relevant ones.
