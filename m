From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Could not acquire lock
Date: Wed, 09 Jul 2025 08:39:07 +0000
Message-ID: <398370.c3051709625@nixpkgs.nixlore.dev>
In-Reply-To: <398370@nixpkgs.nixlore.dev>
References: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370#issuecomment-3051709625
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reliably reproduce this on a raspberry pi.

This happened to me with an older install, which corrupted my boot files somehow and caused me to have to reinstall the system.

After reinstalling, I can do a `nixos-rebuild` on the machine itself with a minimal config, but if I try to deploy (with `deploy-rs`) my full flake-enabled config on the pi, the script hangs on "starting the following units:". I've checked; all units in the list are started without problems. the system is running fine, but somehow `switch-to-configuration` does not exit.

If I Ctrl+C out of the deployment process, the pi will keep working fine, but I can never redeploy it again because I run into the locking issue.

I've tried working around this by using the `--boot` flag, which should set up the grub entry and just start the configuration at the next boot, but this also does not work. The configuration is never written, and only the older generation is available on reboot.

I'll try using https://github.com/NixOS/nixpkgs/pull/422798 when I find some time.
