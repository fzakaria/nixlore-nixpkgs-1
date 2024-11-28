From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: import NIX_XDG_DESKTOP_PORTAL_DIR for xdg-desktop-portal
Date: Thu, 28 Nov 2024 17:32:48 +0000
Message-ID: <357468.c2506561345@nixpkgs.nixlore.dev>
In-Reply-To: <357468@nixpkgs.nixlore.dev>
References: <357468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357468#issuecomment-2506561345
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not required. The environment variable is set before the user systemd starts by `/etc/pam/environment` so it is inherited the user systemd and does not need to be explicitly imported.

I didn't see this due to a corner case whereby a prior KDE session with some hung KDE processes kept the prior user systemd running with the old environment so logging in and out after a `nixos-rebuild switch` did not create a new user systemd with the new environment.
