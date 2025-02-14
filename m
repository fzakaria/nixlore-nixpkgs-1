From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 14:58:46 +0000
Message-ID: <380691.rc1956283603@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2618027924@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2618027924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1956283603
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,177 @@
> [...]
> +@define
> +class VimImpl(ABCBase[VimEntry, VimEntryInfo]):
> +    _default_input_file: Path = field(init=False, default=ROOT / "generated-input.csv")
> +    _default_output_file: Path = field(init=False, default=ROOT / "generated.json")
> +
> +    @t.override
> +    async def get_all_entries(self) -> c.Iterable[VimEntryInfo]:
> +        def init_entry(args: c.Mapping[str, str]) -> VimEntryInfo:

```suggestion
        """Read all plugin entries from the input CSV file.

        Returns:
            Iterator of VimEntryInfo objects representing each plugin
        """
        def init_entry(args: c.Mapping[str, str]) -> VimEntryInfo:
```
