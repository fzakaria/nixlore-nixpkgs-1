From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 18:21:27 +0000
Message-ID: <309911.rc1594459865@nixpkgs.nixlore.dev>
In-Reply-To: <309911.rc1593208573@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev> <309911.rc1593208573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#discussion_r1594459865
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -695,6 +697,20 @@ in
> [...]
> +    systemd.services.systemd-soft-reboot-activate-next-system = {
> +      wantedBy = [ "soft-reboot.target" ];
> +      before = [ "systemd-soft-reboot.service" ];
> +      unitConfig = {
> +        DefaultDependencies = false;
> +        ConditionPathExists = "/run/next-system/activate";
> +      };
> +      serviceConfig.ExecStart = "/run/next-system/activate";

Same argument as not creating `next-system` on `switch`; the current system is already activated so it shouldn't be necessary.
