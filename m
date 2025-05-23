From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Fri, 23 May 2025 11:21:46 +0000
Message-ID: <394871.rc2104380117@nixpkgs.nixlore.dev>
In-Reply-To: <394871.patch.b1b41e622519@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.patch.b1b41e622519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2104380117
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    mpi
> +  ];
> +
> +  buildInputs = lib.optional stdenv.hostPlatform.isLinux numactl;
> +
> +  __darwinAllowLocalNetworking = true;
> +  nativeCheckInputs = [ mpiCheckPhaseHook ];
> +

Sort buildInputs propagatedBuildInputs nativeCheckInputs doCheck cmakeFlags by the sequence they are used in genericBuild,
the correct order should be buildInputs propagatedBuildInputs cmakeFlags doCheck __darwinAllowLocalNetworking nativeCheckInputs
