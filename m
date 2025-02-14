From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 14:58:57 +0000
Message-ID: <380691.rc1956283858@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2618027924@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2618027924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1956283858
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,177 @@
> [...]
> +
> +            return VimEntryInfo(GHRepoInfo.parse(repo_url), branch, alias)
> +
> +        return CsvInput[VimEntryInfo](self.input_file).read(init_entry)
> +
> +    @t.override
> +    def write_entries_info(self, entries_info: c.Iterable[VimEntryInfo]) -> None:
> +        def serialize(entry_info: VimEntryInfo) -> c.Mapping[str, str]:

```suggestion
        """Write plugin entries to the CSV file.

        Args:
            entries_info: Iterator of VimEntryInfo objects to write
        """
        def serialize(entry_info: VimEntryInfo) -> c.Mapping[str, str]:
```
