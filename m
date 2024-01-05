From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: don't include gnome-themes-extra by default
Date: Fri, 05 Jan 2024 14:56:37 +0000
Message-ID: <278941.r1806112288@nixpkgs.nixlore.dev>
In-Reply-To: <278941@nixpkgs.nixlore.dev>
References: <278941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278941#pullrequestreview-1806112288
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed that with this change, indeed `nix-store -q --tree $(nix-instantiate ./nixos/release-combined.nix -A nixos.iso_gnome.x86_64-linux)` no longer contains `gnome-themes-extra` (nor `gtk-2`), which seems like a great improvement.

I'm not familiar enough with Gnome to judge what the risk is that this will produce problems for anyone, but looking at https://gitlab.gnome.org/GNOME/gnome-themes-extra it seems somewhat unlikely.

Reviewed-by: raboof <raboof@users.noreply.github.com>
