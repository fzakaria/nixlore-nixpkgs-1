From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Mon, 14 Oct 2024 10:33:21 +0000
Message-ID: <347315.c2410774168@nixpkgs.nixlore.dev>
In-Reply-To: <347315@nixpkgs.nixlore.dev>
References: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315#issuecomment-2410774168
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that often "hanging" can often also just be waiting for a `Type=oneshot` unit being restarted.  If you are restarting a cron job that takes a few minutes to finish; nixos-rebuild switch will take a few minutes to finish.  Systemd waits synchronously for `Type=oneshot,dbus,notify,notify-reload,forking` units. 

I've often seen people complain it's hanging only for there to be an active job in `systemctl list-jobs`
