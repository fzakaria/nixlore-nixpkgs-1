From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.drbd: 9.2.8 -> 9.2.9
Date: Tue, 14 May 2024 20:27:36 +0000
Message-ID: <309022.rc1600604551@nixpkgs.nixlore.dev>
In-Reply-To: <309022.patch.3d75926e8b6b@nixpkgs.nixlore.dev>
References: <309022@nixpkgs.nixlore.dev> <309022.patch.3d75926e8b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309022#discussion_r1600604551
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -266,6 +266,7 @@ in {
>    dovecot = handleTest ./dovecot.nix {};
>    drawterm = discoverTests (import ./drawterm.nix);
>    drbd = handleTest ./drbd.nix {};
> +  drbd-driver = handleTest ./drbd-driver.nix {};

The `drbd` test above uses the `services.drbd.enable` option, which already enables the kernel module. This test is redundant.

https://github.com/NixOS/nixpkgs/blob/44072e24566c5bcc0b7aa9178a0104f4cfffab19/nixos/modules/services/network-filesystems/drbd.nix#L43
