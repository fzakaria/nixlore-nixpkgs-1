From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Sun, 25 Aug 2024 22:06:55 +0000
Message-ID: <336988.c2309011987@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2309011987
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is the move from /var/db to /var/lib done?

I initially intended to use `DynamicUser`, which requires to move all the service state under `/var/lib/dhcpcd`.
Eventually I had to restore to static id/gid because `DynamicUser` also forces some sandboxing options that can't be relaxed if necessary (see https://github.com/systemd/systemd/issues/20495). Maybe in the future it will be possible.

Anyway, I guess it still makes sense to use /var/lib as it's the path used by the vast majority of services in NixOS.
