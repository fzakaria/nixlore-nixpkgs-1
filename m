From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-sessionx: 0-unstable-2024-09-22 -> 0-unstable-2025-01-07
Date: Wed, 18 Jun 2025 02:41:04 +0000
Message-ID: <415643.rc2153521193@nixpkgs.nixlore.dev>
In-Reply-To: <415643.rc2151198478@nixpkgs.nixlore.dev>
References: <415643@nixpkgs.nixlore.dev> <415643.rc2151198478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415643#discussion_r2153521193
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -870,21 +870,21 @@ in
> [...]
> -        --replace-fail "\$CURRENT_DIR/scripts/sessionx.sh" "$out/share/tmux-plugins/sessionx/scripts/sessionx.sh"
> +        --replace "\$CURRENT_DIR/scripts/sessionx.sh" "$out/share/tmux-plugins/sessionx/scripts/sessionx.sh"
>        substituteInPlace scripts/sessionx.sh \
> -        --replace-fail "/tmux-sessionx/scripts/preview.sh" "$out/share/tmux-plugins/sessionx/scripts/preview.sh"
> +        --replace "/tmux-sessionx/scripts/preview.sh" "$out/share/tmux-plugins/sessionx/scripts/preview.sh"
>        substituteInPlace scripts/sessionx.sh \
> -        --replace-fail "/tmux-sessionx/scripts/reload_sessions.sh" "$out/share/tmux-plugins/sessionx/scripts/reload_sessions.sh"
> +        --replace "/tmux-sessionx/scripts/reload_sessions.sh" "$out/share/tmux-plugins/sessionx/scripts/reload_sessions.sh";

Then it seems that the upstream have not yet adapted to the changed preference of substituteInPlace, rather than using `--replace` which implicitly means `--replace-warn`, one of `--replace-fail`, `--replace-warn` or `--replace-quiet` is preferred in nixpkgs. Please revert the PR back to `--replace-fail` and maybe also consider submitting a change to that effect upstream :)
