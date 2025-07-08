From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-tabnet: init at 4.1.0
Date: Tue, 08 Jul 2025 03:10:55 +0000
Message-ID: <418462.rc2191385886@nixpkgs.nixlore.dev>
In-Reply-To: <418462.patch.91b9ffb05235@nixpkgs.nixlore.dev>
References: <418462@nixpkgs.nixlore.dev> <418462.patch.91b9ffb05235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418462#discussion_r2191385886
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-tabnet/default.nix b/pkgs/development/python-modules/pytorch-tabnet/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'requires = ["poetry>=0.12"]' 'requires = ["poetry-core"]' \
> +      --replace-fail 'build-backend = "poetry.masonry.api"' 'build-backend = "poetry.core.masonry.api"'
> +  '';
> +
> +  build-system = [ poetry-core ];
> +
> +  nativeCheckInputs = [

Put this below `dependencies`
