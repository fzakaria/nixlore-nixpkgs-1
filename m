From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 00:33:24 +0000
Message-ID: <336137.rc1724134349@nixpkgs.nixlore.dev>
In-Reply-To: <336137.r2248937670@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.r2248937670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724134349
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -406,15 +411,28 @@ def add(self, args):
> [...]
> +            checksum = attr["checksum"]
> +
> +            # https://github.com/NixOS/nixpkgs/blob/8a335419/pkgs/applications/editors/neovim/build-neovim-plugin.nix#L36
> +            version_split = attr["version"].split("-unstable-")
> +            version = version_split[1] if len(version_split) > 1 else version_split[0]
> +            date = datetime.strptime(version, "%Y-%m-%d")
> +
> +            pdesc = PluginDesc.load_from_string(config, attr["homePage"] + " as " + name)

I usually do `f` strings instead of `+`, but it's only as preference.

```suggestion
            pdesc = PluginDesc.load_from_string(config, f'{attr["homePage"]} as {name}')
```
