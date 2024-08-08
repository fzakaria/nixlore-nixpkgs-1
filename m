From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxlr-utility: 1.1.1 -> 1.1.1-unstable-2024-08-06
Date: Thu, 08 Aug 2024 09:01:56 +0000
Message-ID: <332757.rc1709006052@nixpkgs.nixlore.dev>
In-Reply-To: <332757.patch.eb8268e6cb2b@nixpkgs.nixlore.dev>
References: <332757@nixpkgs.nixlore.dev> <332757.patch.eb8268e6cb2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332757#discussion_r1709006052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/goxlr-utility.nix b/nixos/modules/services/audio/goxlr-utility.nix
> @@ -28,19 +28,29 @@ with lib;
> [...]
> +        priority = 5;
> +
> +        buildCommand = ''
> +          mkdir -p $out/etc/xdg/autostart
> +          cp ${cfg.package}/share/applications/goxlr-utility.desktop $out/etc/xdg/autostart/goxlr-daemon.desktop
> +          chmod +rw $out/etc/xdg/autostart/goxlr-daemon.desktop
> +          echo "X-KDE-autostart-phase=2" >> $out/etc/xdg/autostart/goxlr-daemon.desktop
> +          substituteInPlace $out/etc/xdg/autostart/goxlr-daemon.desktop --replace goxlr-launcher goxlr-daemon

```suggestion
          substituteInPlace $out/etc/xdg/autostart/goxlr-daemon.desktop \
            --replace-fail goxlr-launcher goxlr-daemon
```
