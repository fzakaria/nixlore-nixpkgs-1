From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb build requires a lot more memory than before
Date: Sun, 28 Apr 2024 15:56:11 +0000
Message-ID: <305015.c2081531566@nixpkgs.nixlore.dev>
In-Reply-To: <305015@nixpkgs.nixlore.dev>
References: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015#issuecomment-2081531566
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to make `systemd.services.nix-daemon.environment.TMPDIR = "/var/tmp/nix-daemon";` work so that it doesn't use `/tmp` (tmpfs) when building, but it runs out of memory anyway on a 12G RAM vm.
Another build attempte with 24G RAM is currently running...
