From: "Vaisakhkm2625" <Vaisakhkm2625@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Wed, 18 Jun 2025 08:41:24 +0000
Message-ID: <373273.c2983256089@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2983256089
X-GitHub-Login: Vaisakhkm2625
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Yes, this is a version issue. You're using a deprecated release of nixpkgs. `mesa-24.2.8` exists in NixOS 24.11, but the stable branch is currently 25.05, which has `mesa-25.0.7` (and unstable has `mesa-25.1.3`).
> 
> Please update to the `nixos-25.05` branch of nixpkgs.

Thanks
so in theory, `export GBM_BACKENDS_PATH="$(nix build --no-link --print-out-paths nixpkgs-unstable\#mesa.drivers)/lib/gbm"`
and it worked... that error went away..
:*) and resulted in segmentation fault.. i didn't even know rust apps have segfault and get one this quickly..


```
2025-06-18T08:26:54.509563Z  INFO niri: starting version 25.05.1 (unknown commit)
2025-06-18T08:26:54.530582Z DEBUG niri_config: loaded config from "/home/vaisakh/.config/niri/config.kdl"
2025-06-18T08:26:54.558580Z  INFO niri::backend::tty: using as the render node: "/dev/dri/renderD128"
2025-06-18T08:26:54.575375Z DEBUG niri::backend::tty: device added: 57857 "/dev/dri/card1"
zsh: segmentation falut (core dumped) ./result/bin/niri
```

for me, my normal install is working... 
but i am trying to add a feature to niri, so local dev version not running...
and just now i tried niri `nixpkgs-unstable`, which is also not working.. 

i will try git bisect to find why this is happening.. if niri crashing still after updating my branchs to nixos-25.05 and report back later (I don't know much of both nix and rust.. but trying best of my abilities)

Thanks @sodiboo for helping me through this...
