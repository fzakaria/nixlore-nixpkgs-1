From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 14:06:25 +0000
Message-ID: <267640.rc1398214808@nixpkgs.nixlore.dev>
In-Reply-To: <267640.patch.c2450c45150d@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev> <267640.patch.c2450c45150d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#discussion_r1398214808
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -991,6 +991,68 @@ in {
> [...]
> +  };
> +
> +  bcachefsUpgradeToLinuxTesting = makeInstallerTest "bcachefs-upgrade-to-linux-testing" {
> +    extraInstallerConfig = {
> +      imports = [ no-zfs-module ];
> +      boot.supportedFilesystems = [ "bcachefs" ];
> +      # We don't have network access in the VM, we need this for `nixos-install`
> +      environment.systemPackages = [ pkgs.linux_testing ];

No, this should be `system.extraDependencies`
