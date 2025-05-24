From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clash-verge: harden systemd service; nixos/clash-verge: readd tunMode
Date: Sat, 24 May 2025 06:16:27 +0000
Message-ID: <402545.rc2105723966@nixpkgs.nixlore.dev>
In-Reply-To: <402545.rc2102796795@nixpkgs.nixlore.dev>
References: <402545@nixpkgs.nixlore.dev> <402545.rc2102796795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402545#discussion_r2105723966
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -42,12 +41,47 @@
> [...]
> +          ];
> +          CapabilityBoundingSet = [
> +            "CAP_NET_ADMIN CAP_NET_RAW CAP_SYS_ADMIN CAP_DAC_OVERRIDE CAP_SETUID CAP_SETGID CAP_CHOWN CAP_MKNOD"
> +          ];
> +          SystemCallFilter = [
> +            "~@aio @chown @clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @pkey @privileged @raw-io @reboot @sandbox @setuid @swap @timer"
> +          ];
> +          SystemCallErrorNumber = "EPERM";

@Moraxyc provided.

Capability mainly come from https://wiki.metacubex.one/startup/service.

Have tried and worked.
