From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Mon, 07 Jul 2025 16:10:14 +0000
Message-ID: <422792.c3045752281@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3045752281
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Setting `NIXOS_OZONE_WL` seems to break clipboard for me. When running through Xwayland on Hyprland, it works fine. With and without this PR clipboard doesn't work for me as soon as I set `NIXOS_OZONE_WL`.
> 
> NIXOS_OZONE_WL environment variable's sole purpose is to be a predicate for enabling Wayland specific Ozone flags (or their equivalent env vars like you had in your global config) in packages. Without this PR, that env var shouldn't be material to how 1password is launched; so makes me wonder if there are some other global configs left around, predicated of this env var's value in your setup.

What other things would I look for? I have a single module for defining these options. https://github.com/khaneliman/khanelinix/blob/main/modules/home/programs/graphical/addons/electron-support/default.nix Disabling the wayland support fixes clipboard, but enabling wayland support breaks it. My point about `before vs after` was that it didn't fix it for me, as stated earlier.
