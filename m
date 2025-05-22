From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clash-verge: harden systemd service; nixos/clash-verge: readd tunMode
Date: Thu, 22 May 2025 15:05:40 +0000
Message-ID: <402545.rc2102796795@nixpkgs.nixlore.dev>
In-Reply-To: <402545.patch.edf880979370@nixpkgs.nixlore.dev>
References: <402545@nixpkgs.nixlore.dev> <402545.patch.edf880979370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402545#discussion_r2102796795
X-GitHub-Login: Aleksanaa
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

How did you get to this set of hardening options, and have you run on this set of options for a quite long time and tested all functionalities with it?
