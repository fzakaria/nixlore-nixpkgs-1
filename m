From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vectorscan: 5.4.10.1 -> 5.4.11
Date: Fri, 17 May 2024 19:54:25 +0000
Message-ID: <303207.rc1605486967@nixpkgs.nixlore.dev>
In-Reply-To: <303207.rc1600467016@nixpkgs.nixlore.dev>
References: <303207@nixpkgs.nixlore.dev> <303207.rc1600467016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303207#discussion_r1605486967
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vectorscan/default.nix b/pkgs/development/libraries/vectorscan/default.nix
> @@ -2,39 +2,67 @@
> [...]
> +          ++ lib.optional stdenv.hostPlatform.avx512Support "-DBUILD_AVX512=ON"
> +      )
> +    );
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    ./bin/unit-hyperscan
> +  '';

applied
