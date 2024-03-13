From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Wed, 13 Mar 2024 20:32:45 +0000
Message-ID: <292494.rc1523878965@nixpkgs.nixlore.dev>
In-Reply-To: <292494.patch.f15d9c9c1e40@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev> <292494.patch.f15d9c9c1e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#discussion_r1523878965
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [
> +    # Include chawan's man pages in mancha's search path
> +    ./mancha-augment-path.diff
> +  ];
> +

```suggestion

  env.NIX_CFLAGS_COMPILE = toString (
    lib.optional stdenv.cc.isClang "-Wno-error=implicit-function-declaration"
  );

```

fixes clang build
