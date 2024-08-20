From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Tue, 20 Aug 2024 19:17:20 +0000
Message-ID: <336137.rc1723858036@nixpkgs.nixlore.dev>
In-Reply-To: <336137@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1723858036
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -382,16 +382,21 @@ def add(self, args):
>          fetch_config = FetchConfig(args.proc, args.github_token)
>          editor = self
>          for plugin_line in args.add_plugins:
> -            log.debug("using plugin_line", plugin_line)
> +            log.debug("using plugin_line %s", plugin_line)
>              pdesc = PluginDesc.load_from_string(fetch_config, plugin_line)
> -            log.debug("loaded as pdesc", pdesc)
> +            log.debug("loaded as pdesc %s", pdesc)

It raised an error where complained at the lack of `%s`
