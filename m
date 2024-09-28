From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sat, 28 Sep 2024 21:01:10 +0000
Message-ID: <344925.c2380893754@nixpkgs.nixlore.dev>
In-Reply-To: <344925@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#issuecomment-2380893754
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been using my option for a long time. I haven't found any problems.

Same here with `confinement`, running since years. The confinement variant would be also more restrictive than the implementation here because all you get is the Nix closure of PostgreSQL. If the `chroot-only` mode is used you don't even need the `Protect*` options because those mounts aren't there in the first place.

The downside is that `systemd-analyze` doesn't detect this properly.

Nevertheless, using the options here is better than nothing, so :+1: from me.
