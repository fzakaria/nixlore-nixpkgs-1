From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 16 Jan 2024 03:02:56 +0000
Message-ID: <273641.rc1452880638@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1452492261@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1452492261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1452880638
X-GitHub-Login: CarlosCraveiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??-??-??|"
> +  '';
> +
> +  preConfigure = ''
> +    cd build_XX
> +  '';
> +
> +  nativeBuildInputs = with libsForQt5; [

Ok, it ended up taking me a while, but it seems that calling the package in `pkgs/by-name/` directly from all-packages "works just fine". I even tested the application locally on my machine that pulls the `simulide` through an overlay and everything seems to "work as it should".
