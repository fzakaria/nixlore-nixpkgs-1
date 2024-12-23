From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape-extensions.inkstitch: fix editor opening
Date: Mon, 23 Dec 2024 03:53:12 +0000
Message-ID: <366606.rc1895211552@nixpkgs.nixlore.dev>
In-Reply-To: <366606.rc1895201870@nixpkgs.nixlore.dev>
References: <366606@nixpkgs.nixlore.dev> <366606.rc1895201870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366606#discussion_r1895211552
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
> @@ -47,6 +30,26 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  pname = "inkstitch";
> +  inherit version;
> +  pyproject = false; # Uses a Makefile (yikes)
> +
> +  src = fetchFromGitHub {
> +    owner = "inkstitch";
> +    repo = "inkstitch";
> +    rev = "refs/tags/v${version}";

Should be `tag`, singular, no?
