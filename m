From: "Lowdude" <Lowdude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN block all connections when install as NixOS service
Date: Mon, 15 Jan 2024 17:00:13 +0000
Message-ID: <281102.c1892521161@nixpkgs.nixlore.dev>
In-Reply-To: <281102@nixpkgs.nixlore.dev>
References: <281102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281102#issuecomment-1892521161
X-GitHub-Login: Lowdude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case this broke the system for anyone else without a direct way to roll back, change the system configuration or disable mullvad, as was my case, this is a relatively quick and dirty fix to disable the mullvad service:

Use a live boot stick of whichever distro you have at hand, mount the hard drive externally and delete or move the systemd unit file under `/nix/store/7l325vpmx...-unit-mullvad-daemon.service/mullvad-daemon.service`. After rebooting, the PC should have functional internet again and the system can be rebuilt without mullvad. There are probably prettier approaches, but this got the job done.

However, this of course does not fix the actual issue of the package / option being broken, but at least it restores the system to a usable state.
