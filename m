From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wpa_supplicant: finetune service dependencies
Date: Sun, 05 Jan 2025 12:30:40 +0000
Message-ID: <366953.c2571609995@nixpkgs.nixlore.dev>
In-Reply-To: <366953@nixpkgs.nixlore.dev>
References: <366953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366953#issuecomment-2571609995
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't nixos-rebuild leave service restarts up to systemd itself by reloading PID1? I believe such reload queues up jobs and upholds/upheldBy steps away if there are pending jobs on the service.

That said I have no idea how to address the `systemctl stop` problem. There is a relevant recent issue on this in https://github.com/systemd/systemd/issues/35636 but in the usual internet forum fashion it got resolved without sharing the solution with the rest of us.

To me personally `systemctl stop` not working is much less of a concern than networking not coming up at all ever again in the off-chance the WiFi card was not plugged in. I imagine there could be another way to reconcile the two (perhaps `Requires = the.device` + `Restart = always` + `RestartSec = 100ms`?) but I won't be the one exploring the solution space here given that `upheldBy` perfectly covers my needs.
