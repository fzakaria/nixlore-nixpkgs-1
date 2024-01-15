From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Mon, 15 Jan 2024 16:43:55 +0000
Message-ID: <273641.rc1452589549@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1452492261@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1452492261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1452589549
X-GitHub-Login: NickCao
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

> I was wondering whether QT based apps should try to use `pkgs/by-name` or stay with the usual `qt*.callPackage`.

These two can co-exist, the package.nix stays in by-name, while an entry is added to all-packages.nix.
