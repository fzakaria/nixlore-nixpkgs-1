From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/caddy: Secure admin API
Date: Sun, 15 Jun 2025 13:53:45 +0000
Message-ID: <389016.c2973884508@nixpkgs.nixlore.dev>
In-Reply-To: <389016@nixpkgs.nixlore.dev>
References: <389016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389016#issuecomment-2973884508
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I totally forgot about this...

The reason for leaving it in draft was I tried using `systemd.sockets` to create the socket for Caddy but that don't seem to work (I think my understanding of systemd socket might have been wrong in the first place).

Seems like Caddy really only wants a path that it can write to and create the admin socket on its own.

[In my own config](https://github.com/stepbrobd/dotfiles/blob/master/modules/nixos/caddy.nix#L26), I simply added the following:

```nix
{ config, ... }:
{ services.caddy.globalConfig = "admin unix/${config.services.caddy.dataDir}/admin.sock"; }
```

and it seem to work well. I think using this as default is quite sensible. So my current plan is to add a boolean knob to Caddy module to enable admin socket as described above if there are no objections.
