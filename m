From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password-gui-beta: adopt Wayland
Date: Sun, 06 Jul 2025 00:02:11 +0000
Message-ID: <422068.c3040463685@nixpkgs.nixlore.dev>
In-Reply-To: <422068@nixpkgs.nixlore.dev>
References: <422068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422068#issuecomment-3040463685
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change was to the wayland library they use for clipboard access. It previously stored the clipboard on disk, but they've submitted a PR that finally got merged where this now lives inside RAM.
>
>     * Copying works from Wayland <-> Wayland (Firefox <-> 1Password)
>
>     * * Copying works from Wayland <-> Wayland (1Password <-> wl-paste)
>
>     * Copying works from Wayland <-> X11  (Firefox -> gedit [using GDK_BACKEND=x11 and confirmed with xwinfo and xlsclients)
>

>     * Note: Copying does not work from X11 -> Wayland with xterm (Primary selection?)

Right. `wl-paste --primary` should show it. By default just making a selection in xterm should copy it to the primary selection. You can coax it to do the modern thing, and copy to clipboard with `nix run nixpkgs#xterm -- -ls -xrm 'XTerm*selectToClipboard: true'`
