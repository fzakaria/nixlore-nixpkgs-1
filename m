From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: klipper
Date: Sun, 11 May 2025 09:42:56 +0000
Message-ID: <405661.c2869658647@nixpkgs.nixlore.dev>
In-Reply-To: <405661@nixpkgs.nixlore.dev>
References: <405661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405661#issuecomment-2869658647
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging by https://github.com/search?q=repo%3AKlipper3d%2Fklipper+i2c_shutdown_on_err&type=code, it looks like the i2c code is in https://github.com/Klipper3d/klipper/blob/master/src/i2ccmds.c

Then, searching for `i2ccmds`, I found it's included conditionally (`CONFIG_WANT_I2C`) in `src/Makefile`

Maybe that flag is suddenly off after the 0.13 update?

In my case, I can see that `i2c_software` is compiled, so it's likely that `CONFIG_WANT_SOFTWARE_I2C` is enabled.
But since I can't see any reference to `i2ccmds`, I think that `CONFIG_WANT_I2C` might be disabled

Same thing for `spidev_oid_lookup`/`spi_software.c`/`spicmds.c`
