From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pinentry: drop gtk2"
Date: Sun, 24 Dec 2023 00:08:27 +0000
Message-ID: <276143.c1868394264@nixpkgs.nixlore.dev>
In-Reply-To: <276143@nixpkgs.nixlore.dev>
References: <276143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276143#issuecomment-1868394264
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the default in home-manager:

>       services.gpg-agent.pinentryFlavor
>           Which pinentry interface to use. If not null, it sets pinentry-program in gpg-agent.conf. Beware that pinentry-gnome3 may not work on non-Gnome systems. You can fix it by
>           adding the following to your system configuration:
>
>               services.dbus.packages = [ pkgs.gcr ];
>
>           For this reason, the default is gtk2 for now.
>
>           Type: null or one of “curses”, “tty”, “gtk2”, “emacs”, “gnome3”, “qt”
>
>           Default: "gtk2"
>
>           Example: "gnome3"
>
>           Declared by:
>               <home-manager/modules/services/gpg-agent.nix>

That's probably worth changing anyway, but in the meantime let's bring back the gtk2 pinentry.
