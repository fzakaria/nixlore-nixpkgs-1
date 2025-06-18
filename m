From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse3: avoid infinite recursion, don't build examples
Date: Wed, 18 Jun 2025 19:20:05 +0000
Message-ID: <417899.rc2155338244@nixpkgs.nixlore.dev>
In-Reply-To: <417899.rc2155333112@nixpkgs.nixlore.dev>
References: <417899@nixpkgs.nixlore.dev> <417899.rc2155333112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417899#discussion_r2155338244
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -76,11 +76,17 @@ stdenv.mkDerivation rec {
> [...]
> +      "-Dudevrulesdir=/udev/rules.d"
> +      "-Duseroot=false"
> +      "-Dinitscriptdir="
> +    ]
> +    # examples fail to build on musl
> +    # error: ‘RENAME_NOREPLACE’ was not declared in this scope
> +    # lib.optionals instead of lib.mesonBool to avoid rebuilds
> +    ++ lib.optionals (stdenv.hostPlatform.isMusl) [ "-Dexamples=false" ]

No, but doing this unconditionally would cause rebuilds which we can't merge to master
