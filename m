From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services/journald: Fix regression with containers, as well as associated tests
Date: Tue, 25 Feb 2025 14:20:39 +0000
Message-ID: <384924.rc1969880914@nixpkgs.nixlore.dev>
In-Reply-To: <384924.rc1969405134@nixpkgs.nixlore.dev>
References: <384924@nixpkgs.nixlore.dev> <384924.rc1969405134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384924#discussion_r1969880914
X-GitHub-Login: tollb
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

@arianvp Actually, I think the `security.audit.enable = true` is important. If you don't enable it, there is a disable script  that gets started by the audit.service unit which stops auditing.  See: 
https://github.com/NixOS/nixpkgs/blob/7eb19b5decb63a5e49bcbcc253887e97bfc6d787/nixos/modules/security/audit.nix#L128
So, I think this is another race condition that might vary by system. This may be what is actually affecting the test runs on hydra as the log there didn't appear to show any dropped audit messages (as observed in my test environment). 

For example, if you look at the hydra log: https://hydra.nixos.org/build/290855155/nixlog/1, I think the following lines reflect that auditing is being disabled:

> auditd # [    6.404124] systemd[1]: Starting Kernel Auditing...
> ...
> auditd # [    6.467483] 8yixi5f59sfmn0bkjqk8qr9ljjfk0rl1-audit-disable[705]: No rules
> auditd # [    6.477845] systemd[1]: Finished Kernel Auditing.
