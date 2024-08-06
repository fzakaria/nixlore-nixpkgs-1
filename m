From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parmetis: use github/KarypisLab/ParMETIS as source
Date: Tue, 06 Aug 2024 14:03:27 +0000
Message-ID: <329102.rc1705601810@nixpkgs.nixlore.dev>
In-Reply-To: <329102.rc1705384322@nixpkgs.nixlore.dev>
References: <329102@nixpkgs.nixlore.dev> <329102.rc1705384322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329102#discussion_r1705601810
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "KarypisLab";
> +    repo = "ParMETIS";
> +    rev = "d90a2a6cf08d1d35422e060daa28718376213659";
> +    hash = "sha256-22YQxwC0phdMLX660wokRgmAif/9tRbUmQWwNMZ//7M=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  enableParallelBuilding = true;

Uh, sorry, I completely forgot, I was just reacting to the parallel build stuff… it *should* just work with CMake builds, but I guess there’s something funky going on here. I think you’d have to drop the `make` stuff in `configurePhase` and just let the CMake hook run naturally, with any required `cmakeFlags` corresponding to [the ones set in the upstream `Makefile`](https://github.com/KarypisLab/ParMETIS/blob/d90a2a6cf08d1d35422e060daa28718376213659/Makefile).
