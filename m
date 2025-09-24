From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Wed, 24 Sep 2025 16:54:52 +0000
Message-ID: <401257.rc2376430032@nixpkgs.nixlore.dev>
In-Reply-To: <401257.patch.a865b22a6e3c@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev> <401257.patch.a865b22a6e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#discussion_r2376430032
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
> @@ -1,5 +1,199 @@
> [...]
> +  outputBin = lib.optionalString withExamples "out";
> +
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [
> +    ./nsosv.patch
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs documentation/make_*

cmake 4 compat would be nice, e.g. by `substituteInPlace` if upstream doesn't maintain 1.3.x anymore

cmake 4 is currently in `staging-next`, failures and fixes are tracked in https://github.com/NixOS/nixpkgs/issues/445447. The hydra failure for `fltk` can be seen here: https://hydra.nixos.org/build/308206733/nixlog/1
