From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Sun, 10 Nov 2024 13:50:33 +0000
Message-ID: <336137.rc1835701446@nixpkgs.nixlore.dev>
In-Reply-To: <336137.patch.3c2cc3049dc3@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.patch.3c2cc3049dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1835701446
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate-py/pluginupdate.py b/maintainers/scripts/pluginupdate-py/pluginupdate.py
> @@ -421,28 +453,117 @@ def generate_nix(self, _plugins, _outfile: str):
> [...]
>              return redirects
>  
>          return update
>  
> +    def merge_results(
> +        self,
> +        current: list[Tuple[PluginDesc, Plugin]],
> +        fetched: List[Tuple[PluginDesc, Union[Exception, Plugin], Optional[Repo]]],

```suggestion
        current: list[tuple[PluginDesc, Plugin]],
        fetched: list[tuple[PluginDesc, Exception | Plugin, Repo | None]],
```
