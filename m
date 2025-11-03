From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Mon, 03 Nov 2025 17:58:44 +0000
Message-ID: <385497.c3481817940@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-3481817940
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Launch a graphical application under kmscon. Enjoy the clusterfuck that ensues

When trying to launch `cosmic-term` in TTY 2, with an active COSMIC session in TTY 1, I get the standard error that it couldn't find `WAYLAND_SOCKET`, `WAYLAND_DISPLAY`, or `DISPLAY`. Not sure what you expected to happen but it seemingly didn't. `btop` works as expected. `lf` works as expected. `krita` gives an error that no Qt platform plugin could be initialized (the expected result if it can't find a graphical session). `fastfetch` reports `Terminal: kmscon`, so I haven't somehow fallen back to `agetty`. `gnome-disks` reports `cannot open display:`. `epiphany` reports a failed assertion and then hits a `trace/breakpoint trap` and generates a core dump.
