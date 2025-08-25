From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tiledb: 0.33.2 -> 0.34.0
Date: Mon, 25 Aug 2025 18:42:04 +0000
Message-ID: <422124.rc2298838672@nixpkgs.nixlore.dev>
In-Reply-To: <422124.patch.31704383c1c0@nixpkgs.nixlore.dev>
References: <422124@nixpkgs.nixlore.dev> <422124.patch.31704383c1c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422124#discussion_r2298838672
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiledb/default.nix b/pkgs/development/python-modules/tiledb/default.nix
> @@ -12,72 +13,71 @@
> [...]
> +  dontUseCmakeConfigure = true;
>  
> +  # We have to run pytest from a diffferent directory to force it to import tiledb from $out
> +  # otherwise it cannot be imported because extension modules are not compiled in sources
>    checkPhase = ''
>      pushd "$TMPDIR"
> -    ${python.interpreter} -m unittest tiledb.tests.all.suite_test
> +    ${python.interpreter} -m pytest --pyargs tiledb${lib.optionalString stdenv.isDarwin " -k 'not test_ctx_thread_cleanup and not test_array'"}

Can this be accomplished with the pytest hook?
