From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Sun, 25 Aug 2024 16:01:51 +0000
Message-ID: <336988.c2308906584@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2308906584
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more extensive testing and fixed a couple of mistakes.

- [x] Migration of the lease files
- [x] Migration doesn't fail if /var/db/dhcpcd can't be removed (may be a bind mount)
- [x] `sudo` can be used in `runHook` (provided `NoNewPrivileges` is disabled)
- [x] Filepaths can be added to the sandbox using `ReadOnlyPaths` and such
- [x] NTP daemon still works without the workaround (tested with chronyd)
