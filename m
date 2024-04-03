From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmenu: init at 1.2.0
Date: Wed, 03 Apr 2024 16:13:40 +0000
Message-ID: <300096.c2035028963@nixpkgs.nixlore.dev>
In-Reply-To: <300096@nixpkgs.nixlore.dev>
References: <300096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300096#issuecomment-2035028963
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick question: Where does this program find user configuration? The `XDG_CONFIG_DIRS` is typically `/etc/xdg:/home/aleksana/.nix-profile/etc/xdg:/nix/profile/etc/xdg:/home/aleksana/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/aleksana/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg` on NixOS (with Home Manager)

See https://github.com/imgurbot12/rmenu/blob/master/rmenu/src/cli.rs#L183-L195
It checks cli flag/env var and if unset it continues checking all directories within `XDG_CONFIG_DIRS` (in the correct priorities, so `~/.config/` if it can first) using the `rmenu` prefix. My understanding is the wrapper that has been added here is launching rmenu with an altered `XDG_DATA_DIRS` env var at runtime adding to the paths being searched.

Yes i did confirm overriding in `~/.config/rmenu/config.yaml` does work.
