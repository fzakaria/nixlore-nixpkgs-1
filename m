From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupysql: init at 0.10.11
Date: Mon, 08 Jul 2024 00:54:19 +0000
Message-ID: <325279.rc1667824251@nixpkgs.nixlore.dev>
In-Reply-To: <325279.rc1667706750@nixpkgs.nixlore.dev>
References: <325279@nixpkgs.nixlore.dev> <325279.rc1667706750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325279#discussion_r1667824251
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +    repo = "jupysql";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-A9zTjH+9RYKcgy4mI6uOMHOc46om06y1zK3IbxeVcWE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail '"sqlalchemy<2.0.29"' '"sqlalchemy"'

Could you use `pythonRelaxDeps` instead?
