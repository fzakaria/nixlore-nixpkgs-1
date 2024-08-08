From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxlr-utility: 1.1.1 -> 1.1.1-unstable-2024-08-06
Date: Thu, 08 Aug 2024 11:13:29 +0000
Message-ID: <332757.rc1709246956@nixpkgs.nixlore.dev>
In-Reply-To: <332757.rc1709005688@nixpkgs.nixlore.dev>
References: <332757@nixpkgs.nixlore.dev> <332757.rc1709005688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332757#discussion_r1709246956
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/goxlr-utility.nix b/nixos/modules/services/audio/goxlr-utility.nix
> @@ -28,19 +28,29 @@ with lib;
> [...]
> +      goxlr-autostart = pkgs.stdenv.mkDerivation {
> +        name = "autostart-goxlr-daemon";
> +        priority = 5;
> +
> +        buildCommand = ''
> +          mkdir -p $out/etc/xdg/autostart
> +          cp ${cfg.package}/share/applications/goxlr-utility.desktop $out/etc/xdg/autostart/goxlr-daemon.desktop
> +          chmod +rw $out/etc/xdg/autostart/goxlr-daemon.desktop

This was straight from https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/make-startupitem/default.nix#L25 but seems unlikely that the read bit wouldn't already be set so I don't mind the change.
