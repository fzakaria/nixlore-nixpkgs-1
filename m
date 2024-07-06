From: "shadyalfred" <shadyalfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: should not depend on broken nvidia_11_legacy390
Date: Sat, 06 Jul 2024 11:18:08 +0000
Message-ID: <319838.c2211741830@nixpkgs.nixlore.dev>
In-Reply-To: <319838@nixpkgs.nixlore.dev>
References: <319838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319838#issuecomment-2211741830
X-GitHub-Login: shadyalfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was not clear in my previous comment. The correct driver for my GPU is the 390 legacy version, so I’m trying to build bumblebee against this version, but it seems that my overlay isn’t being respected, and version 550 gets installed, and bumblebee gets built against it.
```log
these 47 derivations will be built:
  /nix/store/5pav4hyaydhh4zhnkcx009kqpagaq326-NVIDIA-Linux-x86_64-550.78.run.drv
  /nix/store/0bz2724sqh1xa9qsc0nwdra798h7zzj6-nvidia-x11-550.78.drv
  /nix/store/l8arpnahkqbwdw35sdd3mip1ic6dw1ga-primus-lib-unstable-2015-04-28.drv
  /nix/store/878dx2z0ryhv2ragzw5fm4h0ksmg0vv5-NVIDIA-Linux-x86-390.157.run.drv
  /nix/store/v04al1cxw87lqy66yi0gpy790cy3baa6-nvidia-x11-390.157.drv
  /nix/store/4f55xqwfddvh9gw65zgphgb094yi28d2-primusrun.drv
```
I don’t know why nix installs both the 550 and the 390 versions.
