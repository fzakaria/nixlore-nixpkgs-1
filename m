From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Tue, 20 Aug 2024 19:18:20 +0000
Message-ID: <336137.rc1723860106@nixpkgs.nixlore.dev>
In-Reply-To: <336137@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1723860106
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -425,27 +443,101 @@ def generate_nix(self, _plugins, _outfile: str):
> [...]
>          return update
>  
> +    def merge_results(
> +        self,
> +        current: list[Tuple[PluginDesc, Plugin]],
> +        fetched: List[Tuple[PluginDesc, Union[Exception, Plugin], Optional[Repo]]],
> +    ) -> List[Tuple[PluginDesc, Union[Exception, Plugin], Optional[Repo]]]:
> +        result: Dict[str, Tuple[PluginDesc, Union[Exception, Plugin], Optional[Repo]]] = dict(

Those types are copied from `check_results` func, and result of this function will be passed to it
