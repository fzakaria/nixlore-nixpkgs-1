From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Mon, 14 Oct 2024 13:39:39 +0000
Message-ID: <347315.c2411304629@nixpkgs.nixlore.dev>
In-Reply-To: <347315@nixpkgs.nixlore.dev>
References: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315#issuecomment-2411304629
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that often "hanging" can often also just be waiting for a `Type=oneshot` unit being restarted. If you are restarting a cron job that takes a few minutes to finish; nixos-rebuild switch will take a few minutes to finish. Systemd waits synchronously for `Type=oneshot,dbus,notify,notify-reload,forking` units.
> 
> I've often seen people complain it's hanging only for there to be an active job in `systemctl list-jobs`

Well my update service hangs for hours to be clear. Will hang for more if I don't kill it.

And it used to work just fine untill one of the flake updates.
