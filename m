From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] budgiePlugins.budgie-media-player-applet: init at 1.0.0-unstable-2023-12-31
Date: Mon, 16 Oct 2023 23:24:52 +0000
Message-ID: <261152.c1765418370@nixpkgs.nixlore.dev>
In-Reply-To: <261152@nixpkgs.nixlore.dev>
References: <261152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261152#issuecomment-1765418370
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now saw [how libpeas are used](https://github.com/BuddiesOfBudgie/budgie-desktop/blob/312ab1c49212ef84db2cf8b6f250f81ae743eca1/src/panel/plugin_manager.vala#L29) here. I wonder if we should patch libpeas here, previously we do this:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/misc/nautilus-python/fix-paths.patch

From what I saw in nautilus-python, it probably should be run before `pygobject_init`, but I did not test yet

https://github.com/GNOME/libpeas/blob/1.36/loaders/python/peas-plugin-loader-python.c#L252C3-L252C17


/cc @jtojnar
