From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Sun, 10 Nov 2024 14:12:39 +0000
Message-ID: <336137.rc1835705554@nixpkgs.nixlore.dev>
In-Reply-To: <336137.patch.3c2cc3049dc3@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.patch.3c2cc3049dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1835705554
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate-py/pluginupdate.py b/maintainers/scripts/pluginupdate-py/pluginupdate.py
> @@ -421,28 +453,117 @@ def generate_nix(self, _plugins, _outfile: str):
> [...]
> +    def merge_results(
> +        self,
> +        current: list[Tuple[PluginDesc, Plugin]],
> +        fetched: List[Tuple[PluginDesc, Union[Exception, Plugin], Optional[Repo]]],
> +    ) -> List[Tuple[PluginDesc, Union[Exception, Plugin], Optional[Repo]]]:
> +        # transforming this to dict, so lookup is O(1) instead of O(n) (n is len(current))
> +        result: Dict[
> +            str, Tuple[PluginDesc, Union[Exception, Plugin], Optional[Repo]]

```suggestion
    ) -> list[tuple[PluginDesc, Union[Exception, Plugin], Repo | None]]:
        # transforming this to dict, so lookup is O(1) instead of O(n) (n is len(current))
        result: dict[
            str, tuple[PluginDesc, Union[Exception, Plugin], Repo | None]
```
