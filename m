From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services/journald: Fix regression with containers, as well as associated tests
Date: Tue, 25 Feb 2025 16:32:23 +0000
Message-ID: <384924.rc1970139441@nixpkgs.nixlore.dev>
In-Reply-To: <384924.rc1969405134@nixpkgs.nixlore.dev>
References: <384924@nixpkgs.nixlore.dev> <384924.rc1969405134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384924#discussion_r1970139441
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-journal.nix b/nixos/tests/systemd-journal.nix
> @@ -12,11 +12,17 @@ import ./make-test-python.nix (
> [...]
> +      security.audit.enable = true;
>        environment.systemPackages = [ pkgs.audit ];
> +      boot.kernel.sysctl."kernel.printk_ratelimit" = 0;
> +      boot.kernelParams = [ "audit_backlog_limit=8192" ];
>      };
>      nodes.journaldAudit = {
>        services.journald.audit = true;
> +      security.audit.enable = true;

Seems upstream opts out of this behaviour by default; but when it opts in it uses `ExecStopPost` instead

https://github.com/linux-audit/audit-userspace/blob/master/init.d/audit-rules.service.in#L16-L18
