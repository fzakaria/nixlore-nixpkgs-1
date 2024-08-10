From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma 6 breaks existing GNOME installation
Date: Sat, 10 Aug 2024 21:21:11 +0000
Message-ID: <333747.c2282280300@nixpkgs.nixlore.dev>
In-Reply-To: <333747@nixpkgs.nixlore.dev>
References: <333747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333747#issuecomment-2282280300
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a NixOS issue. Both Plasma and Gnome use the same GTK config (`$XDG_CONFIG_HOME/gtk-*`), so when you update your Plasma theme it will modify the same GTK config that Gnome apps use (IIRC [kdePackages.kde-gtk-config](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=kde-gtk-config) does it).

You might be able to do some shell script trickery to copy a pre-made GTK config to that location depending on which desktop you choose at login to have separate themes for each desktop.
