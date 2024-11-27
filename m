From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to export NIX_XDG_DESKTOP_PORTAL_DIR to user systemd environment under sway too
Date: Wed, 27 Nov 2024 20:21:46 +0000
Message-ID: <357464.c2504712806@nixpkgs.nixlore.dev>
In-Reply-To: <357464@nixpkgs.nixlore.dev>
References: <357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357464#issuecomment-2504712806
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teutat3s it is odd that you see `NIX_XDG_DESKTOP_PORTAL_DIR` in your user systemd environment while I do not.

Grepping the `nixpkgs/nixos` it seems this is set via `environment.sessionVariables` by [`portal.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/config/xdg/portal.nix#L159).

Looks like these get set via `/etc/pam/environment`, and I see `pam_env.so` is included before `pam_systemd.so`, so I am guessing user systemd should be inheriting any variables set this way.

Hummm, wonder how it was possible I wasn't seeing `NIX_XDG_DESKTOP_PORTAL_DIR` set... :thinking:
