From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-svg2pdfconverter: init at 1.3.0
Date: Wed, 30 Oct 2024 16:42:11 +0000
Message-ID: <319013.rc1823016758@nixpkgs.nixlore.dev>
In-Reply-To: <319013.patch.f8b11e8a9048@nixpkgs.nixlore.dev>
References: <319013@nixpkgs.nixlore.dev> <319013.patch.f8b11e8a9048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319013#discussion_r1823016758
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-svg2pdfconverter/default.nix b/pkgs/development/python-modules/sphinxcontrib-svg2pdfconverter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-+11Re2NMVilSIATFntzk2QUNiYIkCMq0UsfVL+WumCQ=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  dependencies = [ python3Packages.sphinx ];

`cairosvg` is an optional dependency. Why is it not included?

Also the package may use inkscape / rsvg-convert as external binaries. It would be nice to provide these too.
