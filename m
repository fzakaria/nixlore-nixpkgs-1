From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to export NIX_XDG_DESKTOP_PORTAL_DIR to user systemd environment under sway too
Date: Thu, 28 Nov 2024 17:27:33 +0000
Message-ID: <357464.c2506554931@nixpkgs.nixlore.dev>
In-Reply-To: <357464@nixpkgs.nixlore.dev>
References: <357464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357464#issuecomment-2506554931
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally figured this one out. Turns out it is a bit of a corner case with `nixos-rebuild switch` not being able to fully reset the user systemd instance to the new configuration.

Specifically, if

* `loginctl` shows you have another session (e.g., one that hasn't fully quit due to a hung KDE daemon),
* you rebuild with `nixos-rebuild switch`, and
* you login and logout to reset your environment

it doesn't actually restart your user systemd environment as your user systemd is shared by all your sessions and the prior one is kept running with its old environment by the other session.

So, I explicitly killed off all other sessions, logged out and logged back in, and now everything is fine. My newly started user systemd process has inherited `NIX_XDG_DESKTOP_PORTAL_DIR` from `/etc/pam/environment` and screen sharing is working fine. No sway `systemctl --user import-environment NIX_XDG_DESKTOP_PORTAL_DIR` required.
