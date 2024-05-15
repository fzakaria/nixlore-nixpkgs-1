From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart broken when emulating aarch64
Date: Wed, 15 May 2024 15:56:50 +0000
Message-ID: <311978.c2112921758@nixpkgs.nixlore.dev>
In-Reply-To: <311978@nixpkgs.nixlore.dev>
References: <311978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311978#issuecomment-2112921758
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-build appliance_image.nix on a aarch64-linux system or on a system with boot.binfmt.emulatedSystems = [ "aarch64-linux" ]; produces the following error message:

It doesn't work using binfmt emulation. But I'm unable to produce a build failure on a native aarch64-linux build host. Can you confirm that you also ran into this on a native aarch64-linux host?

I used the current nixos-unstable to realise your expression:
```
nix-build -I nixpkgs=https://github.com/nixos/nixpkgs/archive/205781405197.tar.gz appliance_image.nix
```
