From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friction-graphics: init at 1.0.0-rc.3
Date: Tue, 19 Nov 2024 10:07:16 +0000
Message-ID: <322957.rc1848040134@nixpkgs.nixlore.dev>
In-Reply-To: <322957.rc1681759802@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev> <322957.rc1681759802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957#discussion_r1848040134
X-GitHub-Login: SuperSandro2000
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

Upstream should have install targets for those files and then they should be installed automatically by make install which gets generated from the cmake files.
