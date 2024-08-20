From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Tue, 20 Aug 2024 19:13:50 +0000
Message-ID: <336137.rc1723852260@nixpkgs.nixlore.dev>
In-Reply-To: <336137@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1723852260
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -425,27 +443,101 @@ def generate_nix(self, _plugins, _outfile: str):
> [...]
> +                List of strings, that user passed to `--update` parameter.
> +                By default, we assume it is a list of URIs identical to what
> +                is in input file.
> +
> +        Returns:
> +            True if we should update plugin and False if not.
> +        """
> +        return plugin.name.replace(".", "-") in to_update

Here you can see how optimistic I was for this PR (26 lines of docs to one line of code)
