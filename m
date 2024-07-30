From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_scx: init at 6.10
Date: Tue, 30 Jul 2024 16:35:53 +0000
Message-ID: <331014.c2258764319@nixpkgs.nixlore.dev>
In-Reply-To: <331014@nixpkgs.nixlore.dev>
References: <331014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331014#issuecomment-2258764319
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Is there really much to do? I'd expect at most a change in the kernel config and I don't see that much of an effort here.

`scx` package (https://github.com/sched-ext/scx) needs to be added which will contain userspace schedulers such as `scx_rustland` and for that package to work a kernel with the patchset applied is needed.

A systemd service could also be designed, which will start the userspace scheduler on every boot if desired. These will be implemented under a module `nixos/scx` as `services.scx`.
