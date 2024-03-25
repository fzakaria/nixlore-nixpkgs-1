From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Mon, 25 Mar 2024 15:12:47 +0000
Message-ID: <290122.rc1537758668@nixpkgs.nixlore.dev>
In-Reply-To: <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1537758668
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -67,27 +75,33 @@ in
> [...]
> +
> +      unitConfig.ConditionVirtualization = "oracle";
>  
> +      # Check if the display environment is ready, otherwise fail triggering a restart of the service
> +      preStart = "${pkgs.bash}/bin/bash -c \"if [ -z $DISPLAY ]; then exit 1; fi\"";
> +      serviceConfig = {
> +        ExecStart = pkgs.writeShellScript "virtualboxGuestAdditions-wrapper" ''
> +          ${optionalString (cfg.clipboard) "${kernel.virtualboxGuestAdditions}/bin/VBoxClient --clipboard"}

nit: You can put `kernel.virtualboxGuestAdditions` in `systemd.user.services.virtualboxClient.path` to save you lots of typing here. Then you can just refer to `VBoxClient` directly.
