From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver: password initialization failed
Date: Mon, 24 Nov 2025 19:50:59 +0000
Message-ID: <402969.c3572465118@nixpkgs.nixlore.dev>
In-Reply-To: <402969@nixpkgs.nixlore.dev>
References: <402969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402969#issuecomment-3572465118
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR: this is still[1] an issue on 25.05 with some setups, e.g. with `services.xserver.desktopManager.lxqt.enable = true;` as LXQT installs xscreensaver as a regular dependency of the lxqt package.
Adding `services.xserver.desktopManager.lxqt.enable = true;` is enough to fix the issue.

I'll leave it to the @NixOS/lxqt team to decide whether enabling LXQt should enable the pam option or install xscreensaver via the module system (and removing the dependency in the LXQt package itself).

[1] confirmed with 25.05.1c8ba8d by running and by looking at upcoming 25.11
