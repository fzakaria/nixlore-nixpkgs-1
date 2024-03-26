From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 26 Mar 2024 10:46:23 +0000
Message-ID: <290122.rc1538992613@nixpkgs.nixlore.dev>
In-Reply-To: <290122.rc1530118044@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.rc1530118044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1538992613
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -67,27 +116,39 @@ in
> [...]
> -        PATH=${makeBinPath [ pkgs.gnugrep pkgs.which pkgs.xorg.xorgserver.out ]}:$PATH \
> -          ${kernel.virtualboxGuestAdditions}/bin/VBoxClient-all
> -      '';
> -  })]);
> +  }
> +    (
> +      mkIf cfg.clipboard {
> +        systemd.user.services.virtualboxClientClipboard = mkVirtualBoxUserService "--clipboard";

It was removed again as requested by @blitz as it did not work as expected
