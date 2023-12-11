From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd netboot
Date: Mon, 11 Dec 2023 14:00:34 +0000
Message-ID: <270611.rc1422507211@nixpkgs.nixlore.dev>
In-Reply-To: <270611.rc1417651648@nixpkgs.nixlore.dev>
References: <270611@nixpkgs.nixlore.dev> <270611.rc1417651648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270611#discussion_r1422507211
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -62,7 +62,7 @@ let
>            modules =
>              [ ../modules/installer/netboot/netboot.nix
>                ../modules/testing/test-instrumentation.nix
> -              { key = "serial"; }
> +              { key = "serial"; boot.initrd.systemd.enable = true; }

Maybe renaming `extraConfig` to `extraMachineConfig` and adding an `extraSystemConfig` argument which gets added to the modules list, then adding another test called `uefiNetbootSystemd` or something.

Or if you're in the mood for bigger refactors, making use of how the test thing is based on the module system nowadays, but I'm definitely fine for that not to happen now.
