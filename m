From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Tue, 10 Jun 2025 17:48:34 +0000
Message-ID: <384975.rc2138470195@nixpkgs.nixlore.dev>
In-Reply-To: <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2138470195
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +      "--enable-mpi"
> +      "--enable-mpi-check"
> +      "--disable-shared" # Static linking is mandatory for smpi
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin [
> +      "--enable-maxcpus=4"
> +      "--disable-opencl"
> +    ];

```suggestion
  configureFlags = [
    (lib.enableFeature true "quick-check")
    (lib.enableFeature false "build-examples")
    (lib.enableFeature finalAttrs.enableSimgrid "simgrid")
    (lib.enableFeature finalAttrs.enableMPI "mpi")
    (lib.enableFeature finalAttrs.enableMPI "mpi-check")
    (lib.enableFeature (!finalAttrs.enableMPI) "shared") # Static linking is mandatory for smpi
    (lib.enableFeature stdenv.hostPlatform.isDarwin "maxcpus=4")
    (lib.enableFeature (!stdenv.hostPlatform.isDarwin) "opencl")
  ];
```
