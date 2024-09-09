From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytest-alembic: init at 0.11.1
Date: Mon, 09 Sep 2024 05:31:34 +0000
Message-ID: <340339.rc1749586118@nixpkgs.nixlore.dev>
In-Reply-To: <340339.patch.ab4114ed17a0@nixpkgs.nixlore.dev>
References: <340339@nixpkgs.nixlore.dev> <340339.patch.ab4114ed17a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340339#discussion_r1749586118
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-alembic/default.nix b/pkgs/development/python-modules/pytest-alembic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-A+Nl+DAK8uhC3iOgS1i6x/nj9BJ0My3lpft+pRdoab8=";
> +  };
> +  pyproject = true;
> +  nativeBuildInputs = [ poetry-core ];
> +  dependencies = [
> +    alembic
> +    pytest

`pytest` should go to `buildInputs` to easily override pytest.
See other pytest plugins for a reference.
