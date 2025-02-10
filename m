From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 10 Feb 2025 20:00:35 +0000
Message-ID: <380691.rc1949799673@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1949799673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,177 @@
> [...]
> -                { lib, buildVimPlugin, buildNeovimPlugin, fetchFromGitHub }:
> -
> -                final: prev:
> -                {
> -                """
> -                )
> +@define
> +class MyImpl(ABCBase[MyEntry, MyEntryInfo]):

```suggestion
class Impl(ABCBase[Entry, EntryInfo]):
```
Otherwise the code reads like it got straight copied from the example in the docs.
