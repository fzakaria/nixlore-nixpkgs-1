From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Could not acquire lock
Date: Wed, 09 Jul 2025 17:26:27 +0000
Message-ID: <398370.c3053440674@nixpkgs.nixlore.dev>
In-Reply-To: <398370@nixpkgs.nixlore.dev>
References: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370#issuecomment-3053440674
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After reinstalling, I can do a nixos-rebuild on the machine itself with a minimal config, but if I try to deploy (with deploy-rs) my full flake-enabled config on the pi, the script hangs on "starting the following units:". I've checked; all units in the list are started without problems. the system is running fine, but somehow switch-to-configuration does not exit.

@b12f is this potentially due to a `{systemd-networkd,NetworkManager}-wait-online.service` unit hanging? The hanging of switch-to-configuration is often a symptom of this issue

> If I Ctrl+C out of the deployment process, the pi will keep working fine, but I can never redeploy it again because I run into the locking issue.

This might be an issue with deploy-rs not propagating the CTRL-C through to the program running on the remote machine (will do more research on this). When you say you can "never redeploy", are you saying that the lock is held indefinitely (implying switch-to-configuration never exits)? If the issue is due to what I mentioned above, the failing service should eventually timeout, causing switch-to-configuration to also exit.
