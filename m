From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 00:45:48 +0000
Message-ID: <336137.rc1724140729@nixpkgs.nixlore.dev>
In-Reply-To: <336137.r2248937670@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.r2248937670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724140729
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -425,27 +443,101 @@ def generate_nix(self, _plugins, _outfile: str):
> [...]
> -        def update() -> dict:
> -            plugins = self.load_plugin_spec(config, input_file)
> +        filter_func = functools.partial(self.filter_plugins_to_update, to_update=to_update)
> +        plugins_to_update = list(
> +            filter(filter_func, current_plugin_specs)
> +            if to_update
> +            else current_plugin_specs
> +        )

I'm big on list comprehensions instead of `functools.partial` or `map`/`filter` calls, mostly because they seem to my eyes to read better.

What do you think about this suggestion?

```suggestion
        plugins_to_update = current_plugin_specs if len(to_update) == 0 else [
            description
            for description in current_plugin_specs
            if self.filter_plugins_to_update(description, to_update)
        )
```
