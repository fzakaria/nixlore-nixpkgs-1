From: "hinshun" <hinshun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.typer: switch to fetchFromGitHub, cleanup
Date: Fri, 15 Aug 2025 14:50:50 +0000
Message-ID: <389535.rc2279133648@nixpkgs.nixlore.dev>
In-Reply-To: <389535.patch.6a686fad9bfc@nixpkgs.nixlore.dev>
References: <389535@nixpkgs.nixlore.dev> <389535.patch.6a686fad9bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389535#discussion_r2279133648
X-GitHub-Login: hinshun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
> @@ -2,29 +2,37 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-qy+rR1M6gTxJ/h8WsaNw/VgZCZwAsRngYz32XyIUS6U=";
> +  src = fetchFromGitHub {
> +    owner = "fastapi";
> +    repo = "typer";
> +    tag = version;
> +    hash = "sha256-9YukmX16fn5u7N9K9fUqZsAzKjio4bl70gHNmsYuQxo";

@GaetanLepage I'm curious how this passes CI as this is missing a `=` at the end. Does CI not trigger an evaluation of this diff?
