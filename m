From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape-extensions.inkstitch: fix editor opening
Date: Mon, 23 Dec 2024 03:31:59 +0000
Message-ID: <366606.rc1895201870@nixpkgs.nixlore.dev>
In-Reply-To: <366606.patch.cd87669d6f04@nixpkgs.nixlore.dev>
References: <366606@nixpkgs.nixlore.dev> <366606.patch.cd87669d6f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366606#discussion_r1895201870
X-GitHub-Login: SuperSandro2000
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

```suggestion
    tags = "v${version}";
```
