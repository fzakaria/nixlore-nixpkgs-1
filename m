From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qtile: add sigmanificient in maintainers, use pyproject with build-system
Date: Mon, 13 May 2024 08:21:14 +0000
Message-ID: <311204.rc1598065907@nixpkgs.nixlore.dev>
In-Reply-To: <311204.patch.660ed9a94fac@nixpkgs.nixlore.dev>
References: <311204@nixpkgs.nixlore.dev> <311204.patch.660ed9a94fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311204#discussion_r1598065907
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -34,7 +34,13 @@
> [...]
> -  format = "setuptools";
> +  pyproject = true;
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +    pkg-config
> +  ];

Move this to just above `dependencies`.
