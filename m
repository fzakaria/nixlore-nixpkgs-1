From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-appservice-irc: fix syscall filter
Date: Sat, 02 Dec 2023 20:23:05 +0000
Message-ID: <271740.c1837245358@nixpkgs.nixlore.dev>
In-Reply-To: <271740@nixpkgs.nixlore.dev>
References: <271740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271740#issuecomment-1837245358
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I discovered this the hard way on updating to 23.11. This workaround got me going:

```nix
systemd.services."matrix-appservice-irc".serviceConfig.SystemCallFilter = ["@chown"];
```
