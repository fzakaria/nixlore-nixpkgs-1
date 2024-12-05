From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Thu, 05 Dec 2024 06:23:27 +0000
Message-ID: <329928.rc1870711249@nixpkgs.nixlore.dev>
In-Reply-To: <329928.patch.74c69266e466@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.patch.74c69266e466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r1870711249
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplification/default.nix b/pkgs/development/python-modules/simplification/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "urschrei";
> +    repo = "simplification";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-DgPzcpg6x7kkNfOGypbdVys5iYMyLlf+SjOE1Mr7A+A=";
> +  };
> +
> +  prePatch = ''
> +    cp ${rdp}/{include/header.h,lib/librdp.so} src/simplification

Currently fails with
> cp: cannot stat '/nix/store/vsbz8y1y4bmwbnm457di7dni29kca0zd-rdp-0.13.0/lib/librdp.so': No such file or directory
