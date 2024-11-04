From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.peertube
Date: Mon, 04 Nov 2024 22:39:28 +0000
Message-ID: <350332.c2455846775@nixpkgs.nixlore.dev>
In-Reply-To: <350332@nixpkgs.nixlore.dev>
References: <350332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350332#issuecomment-2455846775
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's weird. The `peertube` service doesn't start at all.

Just ran into this on my NixOS server too. It's on the nixos-24.05 channel. With kernel 6.6.53 the Peertube service would start, but the process would just hang (I assume something node related). No info in journalctl, no info in peertube logs at `/var/lib/peertube/storage/logs`. Reboot did not help. No indication as to what the problem was. I did spot the odd kernel panic, don't have logs unfortunately. So I tried a newer kernel by setting `boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_11` and everything just worked fine again. Weird.
