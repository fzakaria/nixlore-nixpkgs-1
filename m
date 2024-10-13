From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: fix race between namespace setup and resolvconf
Date: Sun, 13 Oct 2024 17:12:40 +0000
Message-ID: <348305.c2409055017@nixpkgs.nixlore.dev>
In-Reply-To: <348305@nixpkgs.nixlore.dev>
References: <348305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348305#issuecomment-2409055017
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd requires paths in ReadWritePaths= to exist before setting up the service sandbox

that's not just a systemd thing, that's a linux namespace thing. i believe that even with this fix, if another service were to edit `/etc/resolv.conf` by, say, `ln -sf /etc/NetworkManager/resolv.conf /etc/resolv.conf`, that wouldn't propagate into your namespace since it's an operation on the `/etc` directory -- not the `/etc/resolv.conf` directory entry.

the /etc directory is secured by user permissions, so it should be safe to just bind `ReadWritePaths=/etc`?
