From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Mon, 27 Jan 2025 23:09:45 +0000
Message-ID: <292049.c2617092418@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-2617092418
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only tangentially related, but I also ran into some issues when setting up `ddcutil` on my laptop: I originally set up `ddcutil` by adding `hardware.i2c.enable`, installing `pkgs.ddcutil` and adding it to `services.udev.packages`, reading the discussion here and on the linked Discourse thread. This got `ddcutil` to work, but  `systemd-udev-settle` (pulled in by ZFS I think) started to hang and delay the boot by 3 minutes whenever my external monitor was connected. I finally figured out that removing `ddcutil` from `services.udev.packages` fixes the issue and `ddcutil` still works without privileges.
