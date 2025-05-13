From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-cmake: add updateScript, 4.1.1 -> 4.2.0
Date: Tue, 13 May 2025 00:17:11 +0000
Message-ID: <404235.rc2085714453@nixpkgs.nixlore.dev>
In-Reply-To: <404235.rc2072922634@nixpkgs.nixlore.dev>
References: <404235@nixpkgs.nixlore.dev> <404235.rc2072922634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404235#discussion_r2085714453
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -30,6 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ python3 ];
> +
> +  # 98% tests passed, 1 tests failed out of 44
> +  # 44 - c_child_requires_c_nodep (Failed)
> +  doCheck = false;
> +

It's a package-tests internal error; it was already present in 4.1.1.
I've added a comment with the appropriate error.
