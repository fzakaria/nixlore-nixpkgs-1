From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-bsp-layout: init at 2.1.0
Date: Fri, 18 Oct 2024 12:45:56 +0000
Message-ID: <349430.rc1806436117@nixpkgs.nixlore.dev>
In-Reply-To: <349430.patch.a1cba1a4a1fb@nixpkgs.nixlore.dev>
References: <349430@nixpkgs.nixlore.dev> <349430.patch.a1cba1a4a1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349430#discussion_r1806436117
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-bsp-layout/package.nix b/pkgs/by-name/ri/river-bsp-layout/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "river-bsp-layout";
> +    rev = "v${version}";
> +    hash = "sha256-LRVZPAS4V5PtrqyOkKUfrZuwLqPZbLoyjn2DPxCFE2o=";
> +  };
> +
> +  cargoHash = "sha256-CtVyRwfIS8R48LUecKXoak+HHB5yNZ5RgguIWOhyFA8=";
> +
> +  meta = with lib; {

Using `with lib` here and then `with lib.maintainers` below is considered bad practice because you are reaching outside the scope of the `with`. In this case, you could change the latter to just `with maintainers` to fix that issue but it's also the case that folks recommend against using `with` period these days so I would suggest instead just removing it from this line and using `lib.licenses` below. IMO you can continue to use `with lib.maintainers` because that is such a small localized scope.
