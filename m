From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Tue, 19 Mar 2024 14:41:58 +0000
Message-ID: <296461.rc1530514340@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1529823833@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1529823833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1530514340
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  souceRoot = "${src.name}/libmambapy";
> +  cmakeFlags = [ "-GNinja" (lib.cmakeBool "BUILD_LIBMAMBAPY" true) ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    ninjaBuildPhase
> +    cp -r libmambapy ../libmambapy
> +    cd ../libmambapy

The latter:
The install phase would install them in the default `lib` output folder for cmake. The python project configuration expects the library to be in `${src.name}/libmambapy/libmambapy/*.so`
