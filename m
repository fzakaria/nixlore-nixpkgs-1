From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Tue, 07 May 2024 23:31:22 +0000
Message-ID: <309911.rc1593208573@nixpkgs.nixlore.dev>
In-Reply-To: <309911.patch.d200a0131586@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev> <309911.patch.d200a0131586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#discussion_r1593208573
X-GitHub-Login: arianvp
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

Should this fall back to `/run/current-system/activate` if `/run/next-system/activate` doesn't exist?
