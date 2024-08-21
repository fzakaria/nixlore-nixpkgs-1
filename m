From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Wed, 21 Aug 2024 09:01:36 +0000
Message-ID: <336137.rc1724702480@nixpkgs.nixlore.dev>
In-Reply-To: <336137.rc1724134796@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.rc1724134796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1724702480
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -425,27 +443,101 @@ def generate_nix(self, _plugins, _outfile: str):
>          """Returns nothing for now, writes directly to outfile"""
>          raise NotImplementedError()
>  
> -    def get_update(self, input_file: str, outfile: str, config: FetchConfig):
> -        cache: Cache = Cache(self.get_current_plugins(self.nixpkgs), self.cache_file)
> +    def filter_plugins_to_update(self, plugin: PluginDesc, to_update: List[str]) -> bool:
> +        """Function for filtering out plugins, that user doesn't want to update.

I am pretty sure this breaks the [Google style](https://sphinxcontrib-napoleon.readthedocs.io/en/latest/example_google.html) I used in this docstring. Though the closest rule I could find is https://docs.astral.sh/ruff/rules/no-signature/
