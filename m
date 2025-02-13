From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Snort: init at 3.6.3.0
Date: Thu, 13 Feb 2025 10:56:35 +0000
Message-ID: <381363.rc1954281451@nixpkgs.nixlore.dev>
In-Reply-To: <381363.patch.ba3b6a7fe81d@nixpkgs.nixlore.dev>
References: <381363@nixpkgs.nixlore.dev> <381363.patch.ba3b6a7fe81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381363#discussion_r1954281451
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snort2/package.nix b/pkgs/by-name/sn/snort2/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    daq
> +    zlib
> +    flex
> +    bison
> +    libtirpc
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];

```suggestion
    (lib.getDev libtirpc)
  ];
```
Could this work?
