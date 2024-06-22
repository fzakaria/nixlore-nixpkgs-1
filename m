From: "wale" <wale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.acpilight.enable only allows root to modify backlight brightness
Date: Sat, 22 Jun 2024 12:05:39 +0000
Message-ID: <292638.c2184008086@nixpkgs.nixlore.dev>
In-Reply-To: <292638@nixpkgs.nixlore.dev>
References: <292638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292638#issuecomment-2184008086
X-GitHub-Login: wale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temporary workaround is manually adding `udev` rules for the given backlight:
```nix
# configuration.nix
services.udev.extraRules = ''
  ACTION=="add", SUBSYSTEM=="backlight", KERNEL=="kbd_backlight", GROUP="video", MODE="0664"
'';
```
Then switch the configuration again, and log-out/reboot.
