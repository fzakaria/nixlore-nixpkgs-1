From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refactor nixos/bash prompt using bash function
Date: Wed, 12 Mar 2025 18:32:29 +0000
Message-ID: <389305.rc1992084679@nixpkgs.nixlore.dev>
In-Reply-To: <389305.patch.e6b7b636e376@nixpkgs.nixlore.dev>
References: <389305@nixpkgs.nixlore.dev> <389305.patch.e6b7b636e376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389305#discussion_r1992084679
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -82,19 +82,27 @@ in
> [...]
> -              PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "
> -            else
> -              PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\\$\[\033[0m\] "
> +
> +            # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
> +            if [ ! -n "$INSIDE_EMACS" ]; then
> +              local TITLE="\[\e]0;\u@\h: \w\a\]"
>              fi

oh wait, forgot inverting the ors to ands...

------

<s>

as the same condition`[ ! -n "$INSIDE_EMACS" ]` is showing up in both these blocks, and it being true in first block results in `return` rightaway;  so, does it mean that the latter block (setting title) will never be run and so can be eliminated?

i tried git-blaming with github's UI, and sifted through these commits; but couldn't figure out the reason for the existence of second block:
* 2023.09 https://github.com/NixOS/nixpkgs/commit/3222262ff1ca4f450c8466c60732eb4a6d274589
* 2018.12 https://github.com/NixOS/nixpkgs/commit/b4b67177b53c23c6fb77aea7f0bc5c559f8bebe5
* 2015.11 https://github.com/NixOS/nixpkgs/commit/833a5971568f8b5ea189126d61d8461d039bb93c

</s>
```
            if [ "$TERM" == "dumb" ] || [ ! -n "$INSIDE_EMACS" ]; then
              return
            fi
```
```
            if [ ! -n "$INSIDE_EMACS" ]; then
              local TITLE="\[\e]0;\u@\h: \w\a\]"
            fi
```
