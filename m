From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastapi-cli: refactor to use python3Packages.fastapi-cli
Date: Wed, 24 Jul 2024 22:08:46 +0000
Message-ID: <329742.rc1690518362@nixpkgs.nixlore.dev>
In-Reply-To: <329742.patch.a21dedffd03f@nixpkgs.nixlore.dev>
References: <329742@nixpkgs.nixlore.dev> <329742.patch.a21dedffd03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329742#discussion_r1690518362
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastapi-cli/package.nix b/pkgs/by-name/fa/fastapi-cli/package.nix
> @@ -1,42 +1,4 @@
> [...]
> -    homepage = "https://github.com/tiangolo/fastapi-cli";
> -    license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ drupol ];
> -    mainProgram = "fastapi-cli";
> -  };
> -}
> +with python3.pkgs;
> +toPythonApplication fastapi-cli

Why not put this in `all-packages.nix`?
