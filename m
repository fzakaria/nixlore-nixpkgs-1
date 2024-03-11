From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A definition for option `services.gpg-agent.pinentryFlavor' is not of type `null or one of "curses", "gtk2", "gnome2", "qt", "emacs"'.
Date: Mon, 11 Mar 2024 04:35:27 +0000
Message-ID: <294698.c1987619633@nixpkgs.nixlore.dev>
In-Reply-To: <294698@nixpkgs.nixlore.dev>
References: <294698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294698#issuecomment-1987619633
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Te error originates from your config since the option changed and tty is no longer an option. To force tty you can choose any of the others (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/pinentry/default.nix#L114-L119) and set `export GPG_TTY=$(tty)` in your bashrc.
> 
> I can't currently find the thread where it was decided to drop the tty flavor.

I understand that due to the change `tty` is no longer an option.

As `tty` is a supported GUI in https://github.com/gpg/pinentry and https://github.com/NixOS/nixpkgs/pull/133542 was not about dropping `tty`, I assume that `tty` getting dropped was not on purpose.

AIUI this change should not have broken my config. And I think I should not need to work around this with `export GPG_TTY=$(tty)`. Or am I missing something?
