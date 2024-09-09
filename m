From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Mon, 09 Sep 2024 00:31:43 +0000
Message-ID: <339050.rc1749415018@nixpkgs.nixlore.dev>
In-Reply-To: <339050.rc1749117270@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev> <339050.rc1749117270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#discussion_r1749415018
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -240,12 +240,55 @@ in
> [...]
> +        ProtectHome = true;
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "noaccess";
> +        ProtectSystem = "full";
> +        RestrictAddressFamilies = "none";

Added an `allowNetworking` enable option.
