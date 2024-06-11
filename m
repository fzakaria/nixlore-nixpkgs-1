From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: update state directory name, harden systemd unit
Date: Tue, 11 Jun 2024 09:25:55 +0000
Message-ID: <318933.rc1634515408@nixpkgs.nixlore.dev>
In-Reply-To: <318933.rc1634490967@nixpkgs.nixlore.dev>
References: <318933@nixpkgs.nixlore.dev> <318933.rc1634490967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318933#discussion_r1634515408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -176,24 +178,53 @@ in {
> [...]
> +        ProtectHome = true;
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "noaccess";
>          ProtectSystem = "strict";
> -        AmbientCapabilities = "CAP_NET_BIND_SERVICE";

If you think that a not big enough group is doing that right now, then sure, just wanted to point out that this then no longer works.
