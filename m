From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/urlwatch: init module
Date: Mon, 08 Sep 2025 14:44:49 +0000
Message-ID: <423275.rc2330480399@nixpkgs.nixlore.dev>
In-Reply-To: <423275.rc2330374247@nixpkgs.nixlore.dev>
References: <423275@nixpkgs.nixlore.dev> <423275.rc2330374247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423275#discussion_r2330480399
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/urlwatch.nix b/nixos/modules/services/monitoring/urlwatch.nix
> @@ -0,0 +1,105 @@
> [...]
> +        LockPersonality = true;
> +        RestrictRealtime = true;
> +        ProtectClock = true;
> +        MemoryDenyWriteExecute = true;
> +        RestrictAddressFamilies = "AF_INET AF_INET6 AF_NETLINK AF_UNIX";
> +        SocketBindDeny = "any";
> +        CapabilityBoundingSet = "~CAP_BLOCK_SUSPEND CAP_BPF CAP_CHOWN CAP_MKNOD CAP_NET_RAW CAP_PERFMON CAP_SYS_BOOT CAP_SYS_CHROOT CAP_SYS_MODULE CAP_SYS_NICE CAP_SYS_PACCT CAP_SYS_PTRACE CAP_SYS_TIME CAP_SYSLOG CAP_WAKE_ALARM";
> +        SystemCallFilter = "~@aio:EPERM @chown:EPERM @clock:EPERM @cpu-emulation:EPERM @debug:EPERM @ipc:EPERM @keyring:EPERM @memlock:EPERM @module:EPERM @mount:EPERM @obsolete:EPERM @pkey:EPERM @privileged:EPERM @raw-io:EPERM @reboot:EPERM @resources:EPERM @sandbox:EPERM @setuid:EPERM @swap:EPERM @timer:EPERM";

I'm not sure this is repetition, but instead whitelisting vs. blacklisting.
I merely took the output systemd-hardening-helper and since I'm just moderately familiar with I don't feel in the position to improve hardening significantly.
