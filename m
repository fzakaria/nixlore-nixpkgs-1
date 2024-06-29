From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: fix impure dependency on /bin/sh
Date: Sat, 29 Jun 2024 03:39:16 +0000
Message-ID: <323167.c2197880351@nixpkgs.nixlore.dev>
In-Reply-To: <323167@nixpkgs.nixlore.dev>
References: <323167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323167#issuecomment-2197880351
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really, we already set the meson option `xkb_bin_dir`:

https://github.com/NixOS/nixpkgs/blob/faff2d62acbb92887c04b6af22e300bf703a2854/pkgs/servers/x11/xorg/xwayland.nix#L133

which is used in the code already: https://gitlab.freedesktop.org/xorg/xserver/-/blob/05c63d2a02d55ff8b8bfb0c5b05a2f76fbeb1a62/xkb/ddxLoad.c#L158

So effectively, we already provide the full path to `xkbcomp`.
