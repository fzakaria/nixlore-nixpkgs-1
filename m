From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Fri, 16 Jan 2026 12:11:57 +0000
Message-ID: <363533.c3759761424@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-3759761424
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like this. I feel this should be reverted.  We're conflating the the virtual console here and  physical consoles.

the `config.console.enable = true` option is about configuring the virtual console. 

The kernel console *might* be connected to a physical tty ( e.g. `console=ttyS0` or `console=hvc0` )  in which you would want to disable all the virtual console stuff. But now this isn't possible anymore.

We should always ship all the `getty-` related units of systemd and let `getty-generator` enable them based on kernel params.

Also, `getty-generator` supports spawning additional gettys based on kernel command lines that were *not* originally connected to the kernel console. And supports spawning PTS and gettys for nspawn-containers. Which this commit breaks.

This makes it so that you can't run nspawn containers on machines that don't have a virtual console. This is really weird.  (https://github.com/NixOS/nixpkgs/pull/470248/changes#r2698286957)
