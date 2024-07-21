From: "illode" <illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS SSH decryption with boot.zfs.extraPools is worse with systemd initrd than with scripted intird
Date: Sun, 21 Jul 2024 04:18:27 +0000
Message-ID: <291223.c2241457398@nixpkgs.nixlore.dev>
In-Reply-To: <291223@nixpkgs.nixlore.dev>
References: <291223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291223#issuecomment-2241457398
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I think the right solution here would be a `boot.initrd.zfs.extraPools` option, indicating pools that ought to be imported and have their keys loaded during initrd instead of stage 2. That way you could just use `systemd-tty-ask-password-agent` to respond to all prompts, wouldn't have to manually import things at all, and importing would work when you want to enter passwords over the console instead of SSH.

That sounds like the best solution. I can take a stab at implementing it.
