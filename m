From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcr-ssh-agent: SSH_AUTH_SOCK not set and service not started automatically
Date: Thu, 27 Aug 2026 07:55:47 +0000
Message-ID: <420193.c5436090632@nixpkgs.nixlore.dev>
In-Reply-To: <420193@nixpkgs.nixlore.dev>
References: <420193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420193#issuecomment-5436090632
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gcr-ssh-agent requires your session to be started by systemd, as it uses systemd's environment mechanism to set SSH_AUTH_SOCK (we couldn't use `/etc/profile` because that would set it for the system itself instead of auto-starting it for your user). I should have documented that better when I made the PR. You could use uwsm with Hyprland, which is also [recommended upstream](https://wiki.hypr.land/Useful-Utilities/Systemd-start/).

This kind of leaves sway users high and dry though, because as the [nixos sway wiki](https://wiki.nixos.org/wiki/Sway) states:

> Running Sway as a systemd user service is not recommended [[2]](https://github.com/swaywm/sway/wiki/Systemd-integration#running-sway-itself-as-a---user-service) [[3]](https://github.com/swaywm/sway/issues/5160)

I need a keyring for sway. The nixos wiki recommends gnome-keyring for sway. Enabling gnome-keyring enables the gcr ssh agent. And the gcr ssh agent doesn't work without a systemd user session. Which is recommended against on the same wiki page.
