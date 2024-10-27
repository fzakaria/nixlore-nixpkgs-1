From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dmgbuild: init at 1.6.2
Date: Sun, 27 Oct 2024 09:42:34 +0000
Message-ID: <351577.rc1818024520@nixpkgs.nixlore.dev>
In-Reply-To: <351577.rc1818023031@nixpkgs.nixlore.dev>
References: <351577@nixpkgs.nixlore.dev> <351577.rc1818023031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351577#discussion_r1818024520
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmgbuild/default.nix b/pkgs/development/python-modules/dmgbuild/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hash = "sha256-PozYxmXumFnptIgb4FM4b/Q5tx0MIS2bVw2kCuGucA8=";
> +  };
> +
> +  postPatch = ''
> +    # relax all deps
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "==" ">="
> +  '';

`pythonRelaxDeps` is not work for this package.

https://github.com/dmgbuild/dmgbuild/blob/198eb9957ebb5b12e8524bb2d4dd63bc047c6594/pyproject.toml#L3
