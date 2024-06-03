From: "krypt0nn" <krypt0nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bCacheFS as root that worked (and continues to work) on 23.11 fails on 24.05
Date: Mon, 03 Jun 2024 05:52:56 +0000
Message-ID: <316396.c2144333236@nixpkgs.nixlore.dev>
In-Reply-To: <316396@nixpkgs.nixlore.dev>
References: <316396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316396#issuecomment-2144333236
X-GitHub-Login: krypt0nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can't boot after updating to NixOS 24.05, although my error messages look *a little* different.

![IMG_20240603_072254](https://github.com/NixOS/nixpkgs/assets/29639507/4fad2646-21bf-45f9-859d-2f6bb5c58f0a)

**UPD:** I managed to solve my problem after a lot of tweaks. It appears that the problem was with the device name in my `fileSystems."/".device` property. Before I was using `UUID=...`, it was displaying a few warnings during boot but I didn't pay attention on them because I know there's an old open issue about multi-device support in systemd. However NixOS 24.05 somehow broke compatibility with this `UUID=...` device name. I discovered some old nixpkgs commit which allows to specify multiple devices using columns, so I gave it a try - and it magically worked! Here's the whole fix in my config file: https://github.com/krypt0nn/dotfiles/commit/bdf430e2b0c43987784b433e90eee28afaeb862c. I just replaced `device = "UUID=..."` by `device = "/dev/sda:/dev/sdb:/dev/nvme0n1p3"` and that's it. I hope this will help people with the same problem.
