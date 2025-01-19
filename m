From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanata: filtering device doesn't work
Date: Sun, 19 Jan 2025 17:11:41 +0000
Message-ID: <375065.c2600947097@nixpkgs.nixlore.dev>
In-Reply-To: <375065@nixpkgs.nixlore.dev>
References: <375065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375065#issuecomment-2600947097
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it is a user config error: you do not set `linux-dev /dev/input/by-path/platform-i8042-serio-0-event-kbd` in your config file `./kanata/kanata.kbd`.

Please note this part of the `configFile` option description:

> You can also set it to your own full config file which overrides all other kanata module options.

This means when you use `configFile = ...`, `devices = [ ... ]` has no effect.  Maybe we can make that behaviour more explicit.  PRs are welcome.
