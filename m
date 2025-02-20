From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 16:07:24 +0000
Message-ID: <383387.rc1963876687@nixpkgs.nixlore.dev>
In-Reply-To: <383387.patch.21862634ccc7@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev> <383387.patch.21862634ccc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#discussion_r1963876687
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -173,10 +175,22 @@ goBuild {
> [...]
> +        if matched == null then str else builtins.head matched;
> +      nvccArches = builtins.map removeSMPrefix cudaArches;
> +    in
> +    ''
> +      substituteInPlace version/version.go \
> +        --replace-fail 0.0.0 '${version}'
> +      substituteInPlace CMakeLists.txt \
> +        --replace-fail native "${builtins.concatStringsSep ";" nvccArches}"

I think we should just use `-DCMAKE_CUDA_ARCHITECTURES=${nvccArches}` pass to `cmake` in the `preBuild` below, no?

It seems more elegant than replacing the default.
