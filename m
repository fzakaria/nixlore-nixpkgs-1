From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/by-name/{a,b,c,d}*: migrate to format = "pyproject"
Date: Thu, 03 Jul 2025 12:24:18 +0000
Message-ID: <421927.rc2182652555@nixpkgs.nixlore.dev>
In-Reply-To: <421927.patch.58f381e9f558@nixpkgs.nixlore.dev>
References: <421927@nixpkgs.nixlore.dev> <421927.patch.58f381e9f558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421927#discussion_r2182652555
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/bkyml/package.nix b/pkgs/by-name/bk/bkyml/package.nix
> @@ -21,24 +19,28 @@ buildPythonApplication rec {
> [...]
> +  build-system = with python3.pkgs; [
> +    setuptools
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    ruamel-yaml
> +    setuptools
> +  ];

If this `setuptools` in `dependencies` is intended, it deserves a comment as you did elsewhere.
