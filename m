From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services/journald: Fix regression with containers, as well as associated tests
Date: Tue, 25 Feb 2025 13:07:08 +0000
Message-ID: <384924.rc1969748898@nixpkgs.nixlore.dev>
In-Reply-To: <384924.rc1969405134@nixpkgs.nixlore.dev>
References: <384924@nixpkgs.nixlore.dev> <384924.rc1969405134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384924#discussion_r1969748898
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

@arianvp Thanks for the quick follow-up. I assumed that your changes were tested and that there was something different between environments. FYI, the test fails reliably in my environment.

I believe that you are correct about the "security.audit.enable = true" being unnecessary. I had added that along with some rules to reduce the amount of audit logging, but I subsequently removed the rules....

I added the rate limiting because of messages that I observed in the journal, e.g.:

> kauditd_printk_skb: 1113 callbacks suppressed
> audit: audit_lost=390 audit_rate_limit=0 audit_backlog_limit=64
> audit: kauditd hold queue overflow

The amount of rate limiting would likely be very environment specific.
I did a quick test with `auditd.wait_for_unit("auditd.service")` and the test still fails in my environment.

Let me know how you'd like to proceed. I can update my first patch to remove the security.audit.enable and adjust the comment. I'm also open to other suggestions.
