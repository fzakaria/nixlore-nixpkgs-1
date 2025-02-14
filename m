From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 14:59:10 +0000
Message-ID: <380691.rc1956284168@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2618027924@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2618027924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1956284168
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,177 @@
> [...]
> -        GET_PLUGINS = f.read()
> -    editor = VimEditor(
> -        "vim", Path("pkgs/applications/editors/vim/plugins"), GET_PLUGINS
> -    )
> -    editor.run()
> +    @t.override
> +    def parse_entry_id(self, to_parse: str) -> VimEntryInfo:
> +        url, branch, alias = to_parse, None, None

```suggestion
        """Parse a plugin entry identifier string.

        Format: "url[@branch] [as alias]"

        Args:
            to_parse: String containing URL and optional branch/alias

        Returns:
            VimEntryInfo parsed from the input string
        """
        url, branch, alias = to_parse, None, None
```
