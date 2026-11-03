From: "mnpqraven" <mnpqraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS SSH decryption with boot.zfs.extraPools is worse with systemd initrd than with scripted intird
Date: Tue, 03 Nov 2026 04:21:00 +0000
Message-ID: <291223.c6595368887@nixpkgs.nixlore.dev>
In-Reply-To: <291223@nixpkgs.nixlore.dev>
References: <291223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291223#issuecomment-6595368887
X-GitHub-Login: mnpqraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not stale, with the upcoming 26.11 release that deprecate `postCommands` in initrd, unlocking zfs pools via ssh becomes harder, I'm actually getting locked out of my box right now because i'm trying to make unlocking all the pools work like the old `zpool import -a`

- added pools to `extraPools`, that's fine, no issue
- now the boot only asks for my boot pool (`zpool`), i have to unlock the rest in userspace
- that's a hassle, so now i'm make the agent to use `--watch` in the systemd service script
- now after unlocking the first pool, the 2222 port closes and the system is stuck at the watch, port 22 in userspace is not opened yet so i'm basically locked out of the box
