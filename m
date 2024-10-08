From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xdg-desktop-portal-gtk: Enable all default portals unconditionally
Date: Tue, 08 Oct 2024 14:59:16 +0000
Message-ID: <345979.c2400094864@nixpkgs.nixlore.dev>
In-Reply-To: <345979@nixpkgs.nixlore.dev>
References: <345979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345979#issuecomment-2400094864
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a shame that most DEs now draw in a whole bag of gnome dependencies including the entire settings daemon.

This was always the default case. Only GNOME, Deepin and Cinnamon were disabling pulling in the extra dependencies.

> Are the gnome specific things of any use on other distro? I doubt it and they increase closure size dramatically.

Other distros have FHS so they can just pick the GSettings schemas from there if they are present.

We do not really need the whole package, just the settings schemas so if someone managed to create a dummy package it might be fine.

Or maybe we could drop those dependencies since DEs that use gnome-settings-daemon might not even use the settings portal implementation from `x-d-p-gtk`. But it is hard to be certain with runtime dependencies.
