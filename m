From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Sun, 25 Aug 2024 12:33:24 +0000
Message-ID: <334180.c2308815533@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-2308815533
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * What's up with the udev scripts that consistently fail?

It runs too early, when the driver is loaded but before the driver is bound to the hardware would be my guess.

Specifically https://github.com/NixOS/nixpkgs/blob/797f7dc49e0bc7fab4b57c021cdf68f595e47841/nixos/modules/hardware/video/nvidia.nix#L280 is not restricted to the type of udev events, so they are executed on all events, even those where the driver isn't yet completely ready for initialization.
