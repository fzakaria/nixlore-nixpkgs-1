From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Feb 2025 14:58:22 +0000
Message-ID: <380691.rc1956283033@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2618027924@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2618027924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1956283033
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,177 @@
> [...]
> +            submodules=result.has_submodules,
>          )
> +        return VimEntry(info=self, fetched=result, nurl_result=prefetched)
> +
> +
> +@define(frozen=True)
> +class VimEntry(Entry[EntryInfo]):
> +    info: VimEntryInfo = field(converter=Entry.info_converter(VimEntryInfo))

```suggestion
    """Represents a Vim plugin entry with fetched information.

    Attributes:
        info: Basic plugin information
        fetched: Fetched GitHub repository data
        nurl_result: Results from nurl prefetch
    """
    info: VimEntryInfo = field(converter=Entry.info_converter(VimEntryInfo))
```
