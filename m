From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-appservice-irc: fix syscall filter
Date: Sat, 02 Dec 2023 20:20:09 +0000
Message-ID: <271740.c1837244799@nixpkgs.nixlore.dev>
In-Reply-To: <271740@nixpkgs.nixlore.dev>
References: <271740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271740#issuecomment-1837244799
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondered why I didn't run into this on our bridge. But oh well.

```nix
systemd.services.matrix-appservice-irc.serviceConfig.SystemCallFilter = lib.mkForce [];
```



> Does this also need backporting to 23.11?

I would think so, they at least share the same appservice and systemd versions.
