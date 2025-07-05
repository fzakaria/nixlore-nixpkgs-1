From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password-gui-beta: adopt Wayland
Date: Sat, 05 Jul 2025 21:48:32 +0000
Message-ID: <422068.c3040309280@nixpkgs.nixlore.dev>
In-Reply-To: <422068@nixpkgs.nixlore.dev>
References: <422068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422068#issuecomment-3040309280
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can test on KDE, Niri, and Hyprland; no problem.

Perfect.

> You just need confirmation copy and paste is consistent?

Here's a rough testing chart
1) Ensure your environment has `NIXOS_OZONE_WL` is set. à la `environment.sessionVariables.NIXOS_OZONE_WL = "1";`

2) Start with stable (`_1password-gui`)

3) Ensure it is actually running under Wayland with `xlsclients` <- there' should be no 1password process there

4) Test copying
- Copy a password by clicking on `Copy` text displayed when mouse is over a redacted field.
- Run `nix shell nixpkgs#wl-clipboard --command wl-paste` to observe Wayland clipboard directly.
- Try pasting again with desktop environment keyboard shortcut

5) Test pasting (this is probably not needed)
- Copy something from a non-1Password application into the clipboard, and try pasting it into 1P.

6) Try clipboard access between Wayland and Xwayland processes. (this is also probably not needed)
Similar to tests 3 and 4, try to pasting into an X11 app and copying from an X11 app.

7) For posterity, you can try the same list with `_1password-gui-beta` too. I'm particularly curious about what they actually changed, such that it prompted them mentioning "secure clipboard access".

Thank you for your help!
