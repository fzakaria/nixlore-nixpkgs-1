From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gremlinpython: 3.6.4 -> 3.7.1
Date: Sat, 10 Feb 2024 15:25:01 +0000
Message-ID: <268309.rc1485168153@nixpkgs.nixlore.dev>
In-Reply-To: <268309.patch.e374cddcbecc@nixpkgs.nixlore.dev>
References: <268309@nixpkgs.nixlore.dev> <268309.patch.e374cddcbecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268309#discussion_r1485168153
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
> @@ -33,13 +35,14 @@ buildPythonPackage rec {
> [...]
>      substituteInPlace setup.py \
> -      --replace 'importlib-metadata<5.0.0' 'importlib-metadata' \
> -      --replace "os.getenv('VERSION', '?').replace('-SNAPSHOT', '.dev-%d' % timestamp)" '"${version}"'
> +      --replace-fail 'importlib-metadata<5.0.0' 'importlib-metadata' \
> +      --replace-fail "os.getenv('VERSION', '?').replace('-SNAPSHOT', '.dev-%d' % timestamp)" '"${version}"'
>    '';
> 
>    # setup-requires requirements

No shit!
