From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swapDevices defining swap files should not be removed in the VM variant
Date: Wed, 06 Mar 2024 20:40:02 +0000
Message-ID: <293665.c1981743588@nixpkgs.nixlore.dev>
In-Reply-To: <293665@nixpkgs.nixlore.dev>
References: <293665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293665#issuecomment-1981743588
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you mean "clears the configured `swapDevices` when `useDefaultFilesystems` is **true**"? Because it uses `mkDefault` when that flag is false which results in `swapDevices` in your system configuration taking precedence. There is also a test for swap devices with a non-default filesystem layout in [nixos/tests/swap-partition.nix](https://github.com/NixOS/nixpkgs/blob/25b19c0549a9c01fbb6e110ef0050d226a368eca/nixos/tests/swap-partition.nix).
