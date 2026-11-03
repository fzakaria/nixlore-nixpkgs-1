From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS SSH decryption with boot.zfs.extraPools is worse with systemd initrd than with scripted intird
Date: Tue, 03 Nov 2026 19:05:36 +0000
Message-ID: <291223.c6612956519@nixpkgs.nixlore.dev>
In-Reply-To: <291223@nixpkgs.nixlore.dev>
References: <291223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291223#issuecomment-6612956519
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yea that blogpost is doing the very weird thing that became common for some reason where the prompt command is added to root's `~/.profile` in initrd at runtime. Partly it's weird because the file can just be configured at build time rather than generated at runtime, but more importantly it's weird because it needlessly disables any other useful shell like the debug and rescue shells at the console. Which is why my recommendation for people who want this behavior of the SSH shell only giving you the password prompt is to put the password prompt in the `command=` field of the authorized public key; if the point is specifically about remote logins, then this is how to do exclusively that without breaking other things.
