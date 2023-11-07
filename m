From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-fzf-tab fails at startup
Date: Tue, 07 Nov 2023 11:33:02 +0000
Message-ID: <265955.c1798328059@nixpkgs.nixlore.dev>
In-Reply-To: <265955@nixpkgs.nixlore.dev>
References: <265955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265955#issuecomment-1798328059
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it is necessary.

1. most of shell plugins doesn't need to be built.
2. each plugin has their own tree structure, and no standard restricts
where to puts the built files and how to load them.
3. the shared dependencies among plugins and shell is too few, which is
really different from a language package management or tools like
treesitter, emacs, vim, and etc.

Kasper Kondzielski ***@***.***> writes:

> I increased my understanding and I have a proposition.
> Afaik it doesn't make any sense to have zsh-fzftab installed without zsh.
> And the both need to be compiled with the same version of glibc.
>
> How about we make some kind of plugin system for zsh like it has been done for treesitter:
>
> (nvim-treesitter.withPlugins (
>         plugins:
>           with plugins; [
>             tree-sitter-comment]))
>
> This way, users would be forced to defined zsh-fzftab in the context of zsh derivation which would ensure that both of them use the same
> version of glibc. Wdyt?
>
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you were mentioned.
