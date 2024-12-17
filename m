From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] switch-to-configuration: Better handling of socket-activated units
Date: Tue, 17 Dec 2024 16:09:01 +0000
Message-ID: <359724.rc1888807270@nixpkgs.nixlore.dev>
In-Reply-To: <359724.patch.878be9c20b28@nixpkgs.nixlore.dev>
References: <359724@nixpkgs.nixlore.dev> <359724.patch.878be9c20b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359724#discussion_r1888807270
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -433,8 +433,9 @@ in
>        fi
>      '';
>  
> -    systemd.services.systemd-udevd =
> -      { restartTriggers = [ config.environment.etc."udev/rules.d".source ];
> +    systemd.services.systemd-udevd = {
> +        restartTriggers = [ config.environment.etc."udev/rules.d".source ];
> +        notSocketActivated = true;

Indentation here is a little off
