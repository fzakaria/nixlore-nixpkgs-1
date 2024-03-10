From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A definition for option `services.gpg-agent.pinentryFlavor' is not of type `null or one of "curses", "gtk2", "gnome2", "qt", "emacs"'.
Date: Sun, 10 Mar 2024 21:09:55 +0000
Message-ID: <294698.c1987363550@nixpkgs.nixlore.dev>
In-Reply-To: <294698@nixpkgs.nixlore.dev>
References: <294698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294698#issuecomment-1987363550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all this should properly be addressed in home-manager to not rely on the aliases defined here https://github.com/NixOS/nixpkgs/blob/3be0c7315f35cadb3ea6942909b368d63584eb8d/pkgs/top-level/aliases.nix#L905-L914

> ```
>        error: A definition for option `services.gpg-agent.pinentryFlavor' is not of type `null or one of "curses", "gtk2", "gnome2", "qt", "emacs"'. Definition values:
>        - In `/nix/store/1qcac74liwlb20imzbfjypim6v1wi4hc-source/p70-home.nix': "tty"
> ```

Te error originates from your config since the option changed and tty is no longer an option. To force tty you can choose any of the others (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/pinentry/default.nix#L114-L119) and set ``export GPG_TTY=$(tty)`` in your bashrc. 

I can't currently find the thread where it was decided to drop the tty flavor.
