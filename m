From: "josephsurin" <josephsurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatter: init at 0-unstable-2023-08-10
Date: Sat, 10 Feb 2024 21:56:52 +0000
Message-ID: <287778.rc1485314980@nixpkgs.nixlore.dev>
In-Reply-To: <287778.rc1485207847@nixpkgs.nixlore.dev>
References: <287778@nixpkgs.nixlore.dev> <287778.rc1485207847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287778#discussion_r1485314980
X-GitHub-Login: josephsurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatter/package.nix b/pkgs/by-name/fl/flatter/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "flatter";
> +    rev = "500e31df6b7308e8101b2a4a9cc816bf8f483417";
> +    hash = "sha256-STYx7cXvkcF+KqrG32pN16HWfEScc0zxkmOmfv43zIw=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater {};
> +
> +  nativeBuildInputs = [ cmake blas gmp mpfr fplll eigen ];

With `strictDeps = true`, building fails as CMake fails to find the needed libraries (BLAS, GMP, etc.). `strictDeps = true` builds fine if these are moved into `buildInputs` instead. Is this preferrable?
