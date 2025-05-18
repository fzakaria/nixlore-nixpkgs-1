From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pluginupdate.py: GITHUB_API_TOKEN -> GITHUB_TOKEN; nvim-treesitter/update.py: source from nurr; vimPlugins.nvim-treesitter: update grammars
Date: Sun, 18 May 2025 12:12:35 +0000
Message-ID: <405955.rc2094505975@nixpkgs.nixlore.dev>
In-Reply-To: <405955.patch.31bc320fd11a@nixpkgs.nixlore.dev>
References: <405955@nixpkgs.nixlore.dev> <405955.patch.31bc320fd11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405955#discussion_r2094505975
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate-py/pluginupdate.py b/maintainers/scripts/pluginupdate-py/pluginupdate.py
> @@ -558,7 +558,16 @@ def merge_results(
> [...]
> -            result[plugin.normalized_name] = (plugin_desc, plugin, redirect)
> +            # Check if plugin is a Plugin object and has normalized_name attribute
> +            if isinstance(plugin, Plugin) and hasattr(plugin, 'normalized_name'):
> +                result[plugin.normalized_name] = (plugin_desc, plugin, redirect)
> +            elif isinstance(plugin, Exception):
> +                # For exceptions, we can't determine the normalized_name
> +                # Just log the error and continue
> +                log.error(f"Error fetching plugin {plugin_desc.name}: {plugin}")

```suggestion
                log.error(f"Error fetching plugin {plugin_desc.name}: {plugin!r}")
```

```py
In [1]: err = Exception("123")

In [2]: print(f"{err}")
123

In [3]: print(f"{err!r}")
Exception('123')
```
