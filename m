From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hap-py: init 0.3.15
Date: Thu, 28 Mar 2024 00:01:07 +0000
Message-ID: <283881.rc1542165396@nixpkgs.nixlore.dev>
In-Reply-To: <283881.patch.5db72db7fae5@nixpkgs.nixlore.dev>
References: <283881@nixpkgs.nixlore.dev> <283881.patch.5db72db7fae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283881#discussion_r1542165396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hap-py/package.nix b/pkgs/by-name/ha/hap-py/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pysam
> +    cython
> +    pandas
> +    psutil
> +    nose
> +    scipy
> +  ];
> +  my-python = pkgs.python3.withPackages my-python-packages;

```suggestion
  python = pkgs.python3.withPackages (p: with p; [
    bx-python
    pysam
    pandas
    psutil
    scipy
  ]);
```

nose is a test dependency usually and cython a compile time only dep
