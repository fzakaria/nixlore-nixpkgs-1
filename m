From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sphinxawesome-theme: init at 5.1.4
Date: Thu, 30 May 2024 11:51:17 +0000
Message-ID: <314095.rc1620561658@nixpkgs.nixlore.dev>
In-Reply-To: <314095.patch.f9f7de76ecea@nixpkgs.nixlore.dev>
References: <314095@nixpkgs.nixlore.dev> <314095.patch.f9f7de76ecea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314095#discussion_r1620561658
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxawesome-theme/default.nix b/pkgs/development/python-modules/sphinxawesome-theme/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-OwikuKJrPo4vNaud/9JToYYJePV6Kew8izYbr/qKTtQ=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "^7.2,<7.3" ">=7.3"
> +  '';

Don't use that, use `pythonRelaxDepsHook`, it has been made for that.
