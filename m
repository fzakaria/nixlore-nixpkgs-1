From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: secure admin API
Date: Sat, 12 Jul 2025 18:14:48 +0000
Message-ID: <389055.c3065930001@nixpkgs.nixlore.dev>
In-Reply-To: <389055@nixpkgs.nixlore.dev>
References: <389055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389055#issuecomment-3065930001
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is rough.

You are trying to assert and build conditional around stuff you can't assert nor depend.
You are only covering a single way to specify a Caddyfile configuration offered by module.  There are 2 more, one of which is JSON and the other can be virtually any configuration format.
You are placing this admin unix socket in `/var/lib/caddy` partly to prevent any arbitrary user on the system to connect to that, and yet `/var/lib/caddy` has extremely open permissions. This location is arbitrary and should not be in `StateDirectory=`. Systemd has `RuntimeDirectory=` for this. What's saving your ass here is that unix sockets in Caddy default to `0200` since `v2.7.0`. 

I just can't. You played a role in jumping ship by dropping my Caddy maintainer back in #368919. And things continue to go downhill in `nixos/caddy` and `pkgs.caddy`.

Maybe now is the time to actually follow through with my desire to move my Caddy efforts out of tree.

Good luck with your module and package. I just had to get this out there.
