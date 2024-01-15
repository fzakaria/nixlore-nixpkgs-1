From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Mon, 15 Jan 2024 17:19:53 +0000
Message-ID: <273641.rc1452618495@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1452492261@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1452492261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1452618495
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

So just to see if I understood correctly... would it be better to migrate the packaging to the old way? and then make the call via libsForQt5.callPackage?
