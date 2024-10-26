From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grap: fix build
Date: Sat, 26 Oct 2024 17:07:50 +0000
Message-ID: <350401.rc1817891465@nixpkgs.nixlore.dev>
In-Reply-To: <350401.patch.017ff7e49610@nixpkgs.nixlore.dev>
References: <350401@nixpkgs.nixlore.dev> <350401.patch.017ff7e49610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350401#discussion_r1817891465
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grap/package.nix b/pkgs/by-name/gr/grap/package.nix
> @@ -38,25 +42,42 @@ stdenv.mkDerivation rec {
> [...]
> +    wrapProgram $out/bin/grap --prefix PYTHONPATH : "$out/${finalAttrs.python.sitePackages}"
> +
> +    cd $out/${finalAttrs.python.sitePackages}
> +    mv pygrap.so _pygrap.so
> +    substituteInPlace pygrap.py \
> +      --replace-fail "import imp" "import importlib" \
> +      --replace-fail "imp." "importlib."
>    '';

seems like this is mostly a workaround for python3.12 removing distutils, please open an upstream issue and link to it. :+1:
