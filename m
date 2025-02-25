From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services/journald: Fix regression with containers, as well as associated tests
Date: Tue, 25 Feb 2025 09:56:47 +0000
Message-ID: <384924.rc1969417026@nixpkgs.nixlore.dev>
In-Reply-To: <384924.rc1969405134@nixpkgs.nixlore.dev>
References: <384924@nixpkgs.nixlore.dev> <384924.rc1969405134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384924#discussion_r1969417026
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

I think we're missing a `auditd.wait_for_unit("auditd.service")` instead perhaps ?
and that's causing `auditd.succeed("grep 'unit=systemd-journald' /var/log/audit/audit.log")` to execute to fast sometimes?
