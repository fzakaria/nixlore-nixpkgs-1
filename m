From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pluginupdate.py: add support for adding/updating individual plugins
Date: Tue, 20 Aug 2024 19:35:15 +0000
Message-ID: <336137.rc1723884847@nixpkgs.nixlore.dev>
In-Reply-To: <336137.r2248937670@nixpkgs.nixlore.dev>
References: <336137@nixpkgs.nixlore.dev> <336137.r2248937670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336137#discussion_r1723884847
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/updater/updater.py b/pkgs/development/lua-modules/updater/updater.py
> @@ -124,7 +124,14 @@ def generate_nix(self, results: List[Tuple[LuaPlugin, str]], outfilename: str):
> [...]
> -    def get_update(self, input_file: str, outfile: str, config: FetchConfig):
> +    def get_update(
> +        self,
> +        input_file: str,
> +        outfile: str,
> +        config: FetchConfig,
> +        # TODO: implement support for adding/updating individual plugins
> +        to_update: Optional[List[str]],

Want to raise an error if this is non-`None` so that it's not frustrating that it's not working?
