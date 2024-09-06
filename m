From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] primme: init at 3.3-pre
Date: Fri, 06 Sep 2024 14:47:29 +0000
Message-ID: <340062.rc1747245054@nixpkgs.nixlore.dev>
In-Reply-To: <340062.patch.02a00439b005@nixpkgs.nixlore.dev>
References: <340062@nixpkgs.nixlore.dev> <340062.patch.02a00439b005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340062#discussion_r1747245054
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/primme/package.nix b/pkgs/by-name/pr/primme/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +  buildInputs = [
> +    blas
> +    lapack
> +  ];
> +
> +  enableParallelBuilding = true;
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

```suggestion
  doCheck = true;
```

`doCheck` is false in cross compilation.
