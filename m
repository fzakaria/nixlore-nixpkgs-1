From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: Fix substituting to many `git` occurrences
Date: Mon, 18 Mar 2024 13:50:10 +0000
Message-ID: <296261.rc1528599143@nixpkgs.nixlore.dev>
In-Reply-To: <296261.patch.01738bd3bd77@nixpkgs.nixlore.dev>
References: <296261@nixpkgs.nixlore.dev> <296261.patch.01738bd3bd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296261#discussion_r1528599143
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fzf-git-sh/default.nix b/pkgs/shells/fzf-git-sh/default.nix
> @@ -39,12 +39,12 @@ stdenv.mkDerivation rec {
> [...]
>        -e "s,\bfzf-tmux\b,${fzf}/bin/fzf-tmux," \
> -      -e "/display-message/!s,\bgit\b,${git}/bin/git,g" \
>        -e "s,\bgrep\b,${gnugrep}/bin/grep," \
>        -e "s,\bsed\b,${gnused}/bin/sed," \
>        -e "/fzf-tmux/!s,\btmux\b,${tmux}/bin/tmux," \
>        -e "s,\bxargs\b,${findutils}/bin/xargs," \
>        -e "s,\bxdg-open\b,${xdg-utils}/bin/xdg-open," \
> +      -e "/display-message\|fzf-git-\$o-widget\|^\( \)*url=\|\$remote_url =~ ^/!s,\bgit\b,${git}/bin/git,g" \

Instead of `\( \)*url=\`, why not just use `\burl=`?

I think it would be better to remove the `^` from `\$remote_url =~ ^` (or at least escape it), since `^` is a special character, so this could cause confusion.
