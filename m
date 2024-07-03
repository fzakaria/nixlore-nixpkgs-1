From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `thinkfan` fails to run
Date: Wed, 03 Jul 2024 09:01:41 +0000
Message-ID: <324253.c2205476192@nixpkgs.nixlore.dev>
In-Reply-To: <324253@nixpkgs.nixlore.dev>
References: <324253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324253#issuecomment-2205476192
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the reason is that the needed [kernel module parameters][1] fails to set.  You can verify that by `cat /sys/module/thinkpad_acpi/parameters/fan_control`.

Reboot you system and it should be fixed.

[1]: https://github.com/NixOS/nixpkgs/blob/1ac95914ce44c081e46e3c1662b351324dcf5098/nixos/modules/services/hardware/thinkfan.nix#L234
