From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Wed, 12 Mar 2025 15:09:31 +0000
Message-ID: <389036.rc1991720088@nixpkgs.nixlore.dev>
In-Reply-To: <389036.rc1990902196@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev> <389036.rc1990902196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#discussion_r1991720088
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -152,14 +152,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            "mpi"
> +          ]
> +          ++ lib.optionals stdenv.hostPlatform.isLinux [
> +            "shmem"
> +            "osh"
> +          ];
> +        s =
> +          lib.optional stdenv.hostPlatform.isLinux "CC"

This review comment wasn't addressed.
