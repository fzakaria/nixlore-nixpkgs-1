From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastapi-cli: refactor to use python3Packages.fastapi-cli
Date: Wed, 24 Jul 2024 22:11:04 +0000
Message-ID: <329742.rc1690520053@nixpkgs.nixlore.dev>
In-Reply-To: <329742.rc1690518362@nixpkgs.nixlore.dev>
References: <329742@nixpkgs.nixlore.dev> <329742.rc1690518362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329742#discussion_r1690520053
X-GitHub-Login: bcdarwin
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

Obviously could be done, but wasn't sure which style was preferred given there are already some such "trivial" `toPythonApplication` uses in `pkgs/by-name`.
