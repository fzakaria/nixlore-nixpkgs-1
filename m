From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] budgiePlugins.budgie-media-player-applet: init at 1.0.0-unstable-2023-12-31
Date: Thu, 19 Oct 2023 01:43:00 +0000
Message-ID: <261152.c1769756690@nixpkgs.nixlore.dev>
In-Reply-To: <261152@nixpkgs.nixlore.dev>
References: <261152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261152#issuecomment-1769756690
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I now saw [how libpeas are used](https://github.com/BuddiesOfBudgie/budgie-desktop/blob/312ab1c49212ef84db2cf8b6f250f81ae743eca1/src/panel/plugin_manager.vala#L29) here. I wonder if we should patch libpeas here, previously we do this:
> 
> [`master`/pkgs/desktops/gnome/misc/nautilus-python/fix-paths.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/misc/nautilus-python/fix-paths.patch?rgh-link-date=2023-10-16T23%3A24%3A52Z)
> 
> From what I saw in nautilus-python, it probably should be run before `pygobject_init`, but I did not test yet
> 
> [GNOME/libpeas@`1.36`/loaders/python/peas-plugin-loader-python.c#L252C3-L252C17](https://github.com/GNOME/libpeas/blob/1.36/loaders/python/peas-plugin-loader-python.c?rgh-link-date=2023-10-16T23%3A24%3A52Z#L252C3-L252C17)

https://github.com/NixOS/nixpkgs/compare/master...FedericoSchonborn:nixpkgs:budgie-media-player-with-libpeas-fix-paths-patch

It works, I didn't test anything else apart from Pluma and Eye of MATE plugins though.

EDIT: Running `nixpkgs-review` on that branch right now:

```shell
37 packages updated:
astroid boatswain budgie-analogue-clock-applet budgie-control-center
budgie-desktop budgie-desktop-with-plugins budgie-gsettings-overrides
budgie-user-indicator-redux calls cheese elementary-code endeavour entangle eog
eom geary gedit gitg gnome-builder gnome-pomodoro gtkd libpeas liferea microdnf
midori midori pitivi pluma pragha rhythmbox tilix totem vala-language-server
valent-unstable xed-editor xplayer xviewer
```

EDIT 2: Out of all those packages, only Astroid, GNOME Builder and Liferea are setting `PYTHONPATH` in the wrapper, tested them by enabling all plugins after removing that and they work fine.
