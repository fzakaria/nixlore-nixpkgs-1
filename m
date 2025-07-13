From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sillytavern: add it
Date: Sun, 13 Jul 2025 09:51:31 +0000
Message-ID: <418452.rc2203277715@nixpkgs.nixlore.dev>
In-Reply-To: <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
References: <418452@nixpkgs.nixlore.dev> <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418452#discussion_r2203277715
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
> @@ -0,0 +1,157 @@
> [...]
> +          );
> +        User = cfg.user;
> +        Group = cfg.group;
> +        Restart = "always";
> +        StateDirectory = "sillytavern";
> +        BindPaths = [
> +          "%S/sillytavern/extensions:${pkgs.sillytavern}/opt/sillytavern/public/scripts/extensions/third-party"
> +        ];

It is advisable to harden service to prevent security issues from 3rd extensions.
```
      CapabilityBoundingSet = [ "" ];
      LockPersonality = true;
      NoNewPrivileges = true;
      PrivateDevices = true;
      PrivateTmp = true;
      ProtectClock = true;
      ProtectControlGroups = true;
      ProtectHome = true;
      ProtectHostname = true;
      ProtectKernelLogs = true;
      ProtectKernelModules = true;
      ProtectKernelTunables = true;
      ProtectProc = "invisible";
      ProtectSystem = "strict";
```
