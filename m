From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] image/repart: build image with buildPackages
Date: Tue, 19 Dec 2023 06:00:12 +0000
Message-ID: <275283.rc1430951494@nixpkgs.nixlore.dev>
In-Reply-To: <275283.rc1430935109@nixpkgs.nixlore.dev>
References: <275283@nixpkgs.nixlore.dev> <275283.rc1430935109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275283#discussion_r1430951494
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -0,0 +1,69 @@
> [...]
> +, btrfs-progs
> +, xfsprogs
> +}:
> +
> +let
> +  amendRepartDefinitions = runCommand "amend-repart-definitions.py"
> +    {
> +      nativeBuildInputs = [ python3 black ruff mypy ];

I'll defer that to a separate PR, just trying to fix the cross-compilation use-case for now
