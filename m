From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.drbd: 9.2.8 -> 9.2.9
Date: Wed, 15 May 2024 17:12:56 +0000
Message-ID: <309022.rc1601992255@nixpkgs.nixlore.dev>
In-Reply-To: <309022.rc1600604551@nixpkgs.nixlore.dev>
References: <309022@nixpkgs.nixlore.dev> <309022.rc1600604551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309022#discussion_r1601992255
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -266,6 +266,7 @@ in {
>    dovecot = handleTest ./dovecot.nix {};
>    drawterm = discoverTests (import ./drawterm.nix);
>    drbd = handleTest ./drbd.nix {};
> +  drbd-driver = handleTest ./drbd-driver.nix {};

The [drbd](https://github.com/birkb/nixpkgs/blob/drbd-kernel-module/nixos/tests/drbd.nix) test validates the userland utilities, but not the kernel driver. The in-tree driver is loaded to create the DRBD devices, but no special driver checks are done.

The [drbd-driver](https://github.com/birkb/nixpkgs/blob/drbd-kernel-module/nixos/tests/drbd-driver.nix) test loads the out-of-tree driver (provided by this package) and validates the version of the loaded driver.

I think we need both tests...
