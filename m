From: "PhoqueEberlue" <PhoqueEberlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Tue, 24 Jun 2025 11:17:16 +0000
Message-ID: <384975.rc2163688438@nixpkgs.nixlore.dev>
In-Reply-To: <384975.rc2138470195@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.rc2138470195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2163688438
X-GitHub-Login: PhoqueEberlue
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

Alright, just removed the opencl one, otherwise it automatically enables it on other platform than darwin.
It should still work for darwin though.
