From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Mon, 25 Mar 2024 16:23:41 +0000
Message-ID: <290122.rc1537869499@nixpkgs.nixlore.dev>
In-Reply-To: <290122.rc1537866267@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.rc1537866267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1537869499
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -67,27 +75,33 @@ in
> [...]
> +      preStart = "${pkgs.bash}/bin/bash -c \"if [ -z $DISPLAY ]; then exit 1; fi\"";
> +      serviceConfig = {
> +        ExecStart = pkgs.writeShellScript "virtualboxGuestAdditions-wrapper" ''
> +          ${optionalString (cfg.clipboard) "${kernel.virtualboxGuestAdditions}/bin/VBoxClient --clipboard"}
> +          ${optionalString (cfg.seamless) "${kernel.virtualboxGuestAdditions}/bin/VBoxClient --seamless"}
> +          ${optionalString (cfg.draganddrop) "${kernel.virtualboxGuestAdditions}/bin/VBoxClient --draganddrop"}
> +
> +          ${kernel.virtualboxGuestAdditions}/bin/VBoxClient -f --vmsvga-session

You have to start each one individually
