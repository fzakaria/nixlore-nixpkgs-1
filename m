From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma 6 breaks existing GNOME installation
Date: Sun, 11 Aug 2024 01:30:11 +0000
Message-ID: <333747.c2282341905@nixpkgs.nixlore.dev>
In-Reply-To: <333747@nixpkgs.nixlore.dev>
References: <333747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333747#issuecomment-2282341905
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be a good idea, but I don't see anything technically wrong with running both, you just can't rely on Plasma or Gnome to manage your GTK theme anymore.

I didn't expect it to completely nuke my existing one though...

> I doubt either Gnome or KDE would classify this as a bug since both desktops are functioning as intended, and I'm not sure what the desktops themselves could even do to fix this. The issue is that GTK applications check $XDG_CONFIG_HOME/gtk-* for the GTK theme, but this file is per-user, not per-desktop so you are intended to have one GTK theme for all of your desktops. Anything beyond that is the wild west.

> If you want this behavior to be "fixed", you are going to have to find a way to automatically change that config file depending on what desktop you login to.

I would suggest that the desktops store their own themes in `$XDG_CONFIG_HOME/gtk-<plasma/gnome>-*`, and symlink it while the desktop is running.
