From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refactor nixos/bash prompt using bash function
Date: Wed, 12 Mar 2025 18:58:46 +0000
Message-ID: <389305.rc1992124191@nixpkgs.nixlore.dev>
In-Reply-To: <389305.patch.e6b7b636e376@nixpkgs.nixlore.dev>
References: <389305@nixpkgs.nixlore.dev> <389305.patch.e6b7b636e376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389305#discussion_r1992124191
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -82,19 +82,27 @@ in
> [...]
> -              PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\\$\[\033[0m\] "
> +
> +            # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
> +            if [ ! -n "$INSIDE_EMACS" ]; then
> +              local TITLE="\[\e]0;\u@\h: \w\a\]"
>              fi
> +
> +            PS1="\n\[\033[$PROMPT_COLOR\][$TITLE\u@\h:\w]\\$\[\033[0m\] "

as the `TITLE` is undefined if this condition is false, so in that case, is there any chance that this can lead to some problems in some scenarios?
