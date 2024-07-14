From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.knocki: init at 0.3.1
Date: Sun, 14 Jul 2024 03:11:00 +0000
Message-ID: <326900.rc1677003886@nixpkgs.nixlore.dev>
In-Reply-To: <326900.rc1676949569@nixpkgs.nixlore.dev>
References: <326900@nixpkgs.nixlore.dev> <326900.rc1676949569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326900#discussion_r1677003886
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knocki/default.nix b/pkgs/development/python-modules/knocki/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "--cov" ""
> +  '';

We do not need to measure coverage because we test to make sure it works.
Just remove `addopts = "--cov"`, please.
