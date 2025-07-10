From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:09:55 +0000
Message-ID: <402019.rc2197692634@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.c24455d0b43d@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.c24455d0b43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197692634
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcap/package.nix b/pkgs/by-name/mc/mcap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    zlib
> +    zstd
> +    lz4
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/include/mcap
> +    cp -r mcap/include/mcap/* $out/include/mcap

Again this is fragile and instead consider


```suggestion
    cp -r mcap/include/mcap/. $out/include/mcap
```

Also, is there any reason the entire derivation couldn't be the `fetchFromGitHub` with a `postPatch` and `meta`?
