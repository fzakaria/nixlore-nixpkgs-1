From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: Do not --enable-link-all-dependencies on Darwin
Date: Sat, 28 Dec 2024 17:23:45 +0000
Message-ID: <368376.rc1898955626@nixpkgs.nixlore.dev>
In-Reply-To: <368376.rc1898953444@nixpkgs.nixlore.dev>
References: <368376@nixpkgs.nixlore.dev> <368376.rc1898953444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368376#discussion_r1898955626
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -123,10 +123,6 @@ stdenv.mkDerivation (
>        else
>          preBuild;
>  
> -    # Add Octave's shared objects to ld library path for some packages which
> -    # need to link their C/C++/Fortran code against Octave's internals.
> -    LD_LIBRARY_PATH = lib.makeLibraryPath nativeBuildInputs';

Yes, that was the plan. The `LD_LIBRARY_PATH` line commit will be removed.
