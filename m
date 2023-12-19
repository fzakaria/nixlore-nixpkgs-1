From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Tue, 19 Dec 2023 05:38:17 +0000
Message-ID: <275283.rc1430935699@nixpkgs.nixlore.dev>
In-Reply-To: <275283.rc1430934750@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev> <275283.rc1430934750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#discussion_r1430935699
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -0,0 +1,69 @@
> [...]
> +  amendRepartDefinitions = runCommand "amend-repart-definitions.py"
> +    {
> +      nativeBuildInputs = [ python3 black ruff mypy ];
> +    } ''
> +    install ${./amend-repart-definitions.py} $out
> +    patchShebangs --build $out
> +
> +    black --check --diff $out

Just saw that you were just moving out this expression and this was already in use before. Feel free to skip this change or do this in another PR.
