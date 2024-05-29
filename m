From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.swh-*: init
Date: Wed, 29 May 2024 11:56:52 +0000
Message-ID: <315400.rc1618755186@nixpkgs.nixlore.dev>
In-Reply-To: <315400.patch.b5de795ba9ee@nixpkgs.nixlore.dev>
References: <315400@nixpkgs.nixlore.dev> <315400.patch.b5de795ba9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315400#discussion_r1618755186
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attrs-strict/default.nix b/pkgs/development/python-modules/attrs-strict/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  build-system = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.setuptools-scm
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    attrs
> +  ];

Consume these directly as function args when packaging within python-modules.

The way you are currently packaging them makes them stick to the current `python3` and prevent multiple versioned package sets.
