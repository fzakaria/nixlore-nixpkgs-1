From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nh-clean: takes 1m on boot
Date: Mon, 28 Apr 2025 08:46:03 +0000
Message-ID: <402401.c2834476955@nixpkgs.nixlore.dev>
In-Reply-To: <402401@nixpkgs.nixlore.dev>
References: <402401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402401#issuecomment-2834476955
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong because the service is persistent, if the system was off during the time the service _would_ have run, it will instead run on boot. By default it's weekly, so if the system was off 1 week after the timer previously triggered, it will instead trigger on boot:

[Persistent=](https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html#Persistent=)
> When the timer is activated, the service unit is triggered immediately if it would have been triggered at least once during the time when the timer was inactive. Such triggering is nonetheless subject to the delay imposed by RandomizedDelaySec=. This is useful to catch up on missed runs of the service when the system was powered down.

Is it still slow if you just run `nh clean all <whatever your extraArgs are if set>` manually instead of via the timer/service? If it is, the slowness needs reporting to `nh`: https://github.com/nix-community/nh
