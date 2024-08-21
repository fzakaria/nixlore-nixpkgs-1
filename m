From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 00:39:45 +0000
Message-ID: <336137.rc1724137276@nixpkgs.nixlore.dev>
In-Reply-To: <336137.r2248937670@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.r2248937670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724137276
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -425,27 +443,101 @@ def generate_nix(self, _plugins, _outfile: str):
> [...]
> +    def get_update(self, input_file: str, outfile: str, config: FetchConfig, to_update: Optional[List[str]]):
> +        if to_update is None:
> +            to_update = []
> +
> +        current_plugins = self.get_current_plugins(config, self.nixpkgs)
> +        current_plugin_specs = self.load_plugin_spec(config, input_file)
> +
> +        cache: Cache = Cache(map(lambda x: x[1], current_plugins), self.cache_file)

What do you think about this de-structuring in a list comprehension?

```suggestion
        cache: Cache = Cache([plugin for _description, plugin in current_plugins], self.cache_file)
```
