From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypy: 7.3.17 -> 7.3.19
Date: Tue, 13 May 2025 11:33:16 +0000
Message-ID: <393847.rc2086601687@nixpkgs.nixlore.dev>
In-Reply-To: <393847.rc2084875134@nixpkgs.nixlore.dev>
References: <393847@nixpkgs.nixlore.dev> <393847.rc2084875134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393847#discussion_r2086601687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
> @@ -192,13 +195,18 @@ stdenv.mkDerivation rec {
>        mkdir -p $out/${executable}-c/pypy/bin
>        mv $out/bin/${executable} $out/${executable}-c/pypy/bin/${executable}
>        ln -s $out/${executable}-c/pypy/bin/${executable} $out/bin/${executable}
> +    ''
> +    # _testcapi is compiled dynamically, into the store.
> +    # This would fail if we don't do it here.
> +    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +      pushd /

But don't we then want to cd to either $out or build root?
This would to very strange things without the sandbox.
