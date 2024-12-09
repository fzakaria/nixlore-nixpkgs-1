From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conda: fix aarch64-linux
Date: Mon, 09 Dec 2024 22:37:37 +0000
Message-ID: <363620.rc1876859757@nixpkgs.nixlore.dev>
In-Reply-To: <363620.patch.b766f4430579@nixpkgs.nixlore.dev>
References: <363620@nixpkgs.nixlore.dev> <363620.patch.b766f4430579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363620#discussion_r1876859757
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
> @@ -44,10 +44,23 @@
>  # $ conda install spyder
>  let
>    version = "24.9.2";
> -  src = fetchurl {
> -    url = "https://repo.anaconda.com/miniconda/Miniconda3-py312_${version}-0-Linux-x86_64.sh";
> -    hash = "sha256-jZNrpgAwDgjso9h03uiMYcbzkwNZeytmuu5Ur097QSI=";
> -  };
> +  selectSystem = attrs: attrs.${stdenv.hostPlatform.system};

```suggestion
  selectSystem = attrs: attrs.${stdenv.hostPlatform.system} or (throw "conda: ${stdenv.hostPlatform.system} is not supported");
```

Would be nice to have a fallback just incase someone uses `allowUnsupportedSystem` or similar
