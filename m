From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: update state directory name, harden systemd unit
Date: Tue, 11 Jun 2024 09:28:50 +0000
Message-ID: <318933.rc1634521392@nixpkgs.nixlore.dev>
In-Reply-To: <318933.rc1634490967@nixpkgs.nixlore.dev>
References: <318933@nixpkgs.nixlore.dev> <318933.rc1634490967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318933#discussion_r1634521392
X-GitHub-Login: mweinelt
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

I'm pointing that out in the commit message, and will likely add release notes.
