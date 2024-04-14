From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luksroot: Use keyctl over ramfs
Date: Sun, 14 Apr 2024 13:26:13 +0000
Message-ID: <273591.c2054061600@nixpkgs.nixlore.dev>
In-Reply-To: <273591@nixpkgs.nixlore.dev>
References: <273591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273591#issuecomment-2054061600
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to switch to systemd using the `boot.initrd.systemd.enable` option. Which ended up really annoying:

First `boot.initrd.systemd` lacks mkMerge or something like that, so nix required me to write my config in a specific order.
Also when I was not supplying the password immediately on time, systemd goes to emergency mode and sucks there forever. In best case, you're still be able to reboot again via ssh. In worst case you'll need physical access to the machine. Maybe some extra config could help - just switching to systemd is completely unusable. Can some one provide a better working full example? Maybe mount option `x-systemd.mount-timeout=0` could help.

Sorry but scripted stage 1 is (at least at this time) much more reliable to bring up the system.
