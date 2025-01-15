From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.gvfs: 'pkexec not found' when nautilus uses gvfsd-admin
Date: Wed, 15 Jan 2025 16:22:01 +0000
Message-ID: <373718.c2593372114@nixpkgs.nixlore.dev>
In-Reply-To: <373718@nixpkgs.nixlore.dev>
References: <373718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373718#issuecomment-2593372114
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much! That's a lot of detail.
Home manager-generated sway config has this line:

`exec "/nix/store/fizhmjga78lvd077wrf6zpi3jn36ml9v-dbus-1.14.10/bin/dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP XDG_SESSION_TYPE NIXOS_OZONE_WL XCURSOR_THEME XCURSOR_SIZE; systemctl --user reset-failed && systemctl --user start sway-session.target && swaymsg -mt subscribe '[]' || true && systemctl --user stop sway-session.target"`

I assume adding PATH here would work too?
