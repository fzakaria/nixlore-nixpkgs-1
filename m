From: "illode" <illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS SSH decryption with boot.zfs.extraPools is worse with systemd initrd than with scripted intird
Date: Sun, 21 Jul 2024 03:43:23 +0000
Message-ID: <291223.c2241448341@nixpkgs.nixlore.dev>
In-Reply-To: <291223@nixpkgs.nixlore.dev>
References: <291223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291223#issuecomment-2241448341
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Replace `killall zfs` with `systemctl restart zfs-import-${poolname}.service`?

This almost works, but it depends on:
1. Knowing the pool name(s) in advance
2. All targets having the same pools OR changing the decrypt command depending on the target's setup

Some of my machines have more / different pools than others depending on their needs. I would need to create / generate a separate script for each machine, which is unnecessarily cumbersome and complex.

It would definitely be a viable solution for people with simpler setups, though.
