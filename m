From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Wed, 24 Sep 2025 17:03:08 +0000
Message-ID: <401257.rc2376448472@nixpkgs.nixlore.dev>
In-Reply-To: <401257.rc2376430032@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev> <401257.rc2376430032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#discussion_r2376448472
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

https://github.com/user-attachments/assets/a661ac7e-62f0-426d-902c-2319d282e809
There is more failures on the way to freecad, but fltk is among them, which is why i went looking for open fltk PRs in the first place XD
