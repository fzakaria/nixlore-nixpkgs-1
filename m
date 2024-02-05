From: "avitex" <avitex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make gnome-keyring PAM module components configurable
Date: Mon, 05 Feb 2024 11:00:14 +0000
Message-ID: <284173.c1926720222@nixpkgs.nixlore.dev>
In-Reply-To: <284173@nixpkgs.nixlore.dev>
References: <284173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284173#issuecomment-1926720222
X-GitHub-Login: avitex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does #140824 describe an alternative way to fix this issue?

Good question, I haven't really looked much into `gcr` yet, but ultimately if the plan resulted in disabling or removing the SSH component at compile time or as a default within the `gnome-keyring` daemon, yes this would solve the problem, however I haven't seen much movement upstream in keyring to do this.

These are probably relevant too: 
- https://wiki.archlinux.org/title/GNOME/Keyring#SSH_keys (specifically the note about the eventual plan to remove the SSH compoent from gnome-keyring-daemon, which seems to have stalled)
- https://fedoraproject.org/wiki/Changes/ModularGnomeKeyring

The problem this PR is trying to solve is that the [gnome-keyring PAM module spawns a `gnome-keyring-daemon`](https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/master/pam/gkr-pam-module.c?ref_type=heads#L357) and as it doesn't pass a `--components` argument to `gnome-keyring-daemon`, the daemon (if configured with `WITH_SSH`) will [default to running the SSH component](https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/master/daemon/gkd-main.c?ref_type=heads#L91).

The solution I've been using locally is to override the `gnome-keyring` package, configuring it with `--disable-ssh-agent`, which disables the SSH component globally at compile time. This was also mentioned here - https://discourse.nixos.org/t/disable-ssh-agent-from-gnome-keyring-on-gnome/28176/5

The other solution I've seen mentioned is to disable [`/etc/xdg/autostart/gnome-keyring-ssh.desktop`](https://gitlab.gnome.org/GNOME/gnome-keyring/-/blob/master/daemon/gnome-keyring-ssh.desktop.in.in?ref_type=heads#L5), but when I looked into this a while ago, I came to the conclusion this is specific to the daemon that is run directly as a service and doesn't control the PAM module's invocation of the daemon. There is a possibility I could be wrong about this being an issue, it's been quite a while since I did the initial work.
