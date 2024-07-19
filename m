From: "socksy" <socksy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friction-graphics: init at 1.0.0-rc.3
Date: Fri, 19 Jul 2024 23:39:25 +0000
Message-ID: <322957.rc1685144335@nixpkgs.nixlore.dev>
In-Reply-To: <322957.rc1681759802@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev> <322957.rc1681759802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957#discussion_r1685144335
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  buildPhase = ''
> +    export VERBOSE=1
> +    cmake --build . --config Release
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp src/app/friction $out/friction
> +  '';

I am not so familiar with cmake in general, is this something that's provided out of the box that is preferred over `cp`? I can't find anything related to installing in any of the `*.cmake` or `CMakeLists.txt` files. Installing isn't documented in the repo. 

I looked around in other packages to see what they were doing for other cmake projects, and had found at least some use `cp` in this fashion, hence I followed it. I guess I could use GNU `install` instead? I'm a bit confused by this part in general...
