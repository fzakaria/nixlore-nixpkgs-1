From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.21.0 -> 0.22.0
Date: Mon, 11 Mar 2024 23:30:08 +0000
Message-ID: <293938.c1989635225@nixpkgs.nixlore.dev>
In-Reply-To: <293938@nixpkgs.nixlore.dev>
References: <293938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293938#issuecomment-1989635225
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> [nix-shell:/dev/shm/nixpkgs-review/pr-293938]$ cat results/sunshine/share/applications/sunshine.desktop | grep ^Exec|  head -n1
> Exec=/usr/bin/env systemctl start --u sunshine
> ```
> 
> bump LGTM, but could you patch the desktop entry to not assume FHS? Assume `systemctl` is available in `PATH`, because a nix-store path will cause other problems

Oof, I didn't even notice that -- looks like it slipped in here: https://github.com/LizardByte/Sunshine/pull/1768
I just substituted to switch the desktop entry back to running without `systemd` like it did before -- separately working on a module [here](https://github.com/NixOS/nixpkgs/pull/294641) to actually run it as a daemon.
