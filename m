From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbork journals audit logs and introduce audit option
Date: Mon, 17 Feb 2025 03:15:00 +0000
Message-ID: <379629.c2661869874@nixpkgs.nixlore.dev>
In-Reply-To: <379629@nixpkgs.nixlore.dev>
References: <379629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379629#issuecomment-2661869874
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge was brought to my attention as the routine upgrade introduced a new unit: `systemd-journald-audit.socket`.  

Currently, audit-related configurations in NixOS are not well-organized. We have both `security.audit` and `security.auditd`:  

- `security.audit` provides some attributes to configure audit rules, but does not include a background daemon to receive audit events. When enabled, the kernel boots with `audit=1`, and `audit.service` is present to initialize `audit.rules`, but no daemon is running in the background.  
- `security.auditd` has only an `enable` option. When enabled, it provides `auditd.service`, which runs the `auditd` daemon to log audit events to `/var/log/audit/audit.log`. And no default configuration file is set for this service, which may cause unexpected behavior (#44059). 

Previous setup requires enabling both `security.audit` and `security.auditd` to make auditing fully functional, which is quite confusing.  

Since this merge introduces the `services.journald.audit` option, I believe it could serve as a replacement for `security.auditd.enable`. However, unconditionally re-enabling `systemd-journald-audit.socket` when `security.auditd` is enabled will lead to redundant audit event logs in both `journal` and `audit.log`.  

From my perspective:  
- If `security.audit` is enabled but `security.auditd` is not, then `systemd-journald-audit.socket` should be enabled.  
- If `security.auditd` is enabled, we do not need `systemd-journald-audit.socket`.  

---

EDIT:
I was wrong. I just checked [`nixos/modules/security/audit.nix`](../blob/master/nixos/modules/security/audit.nix) and [`nixos/modules/security/auditd.nix`](../blob/master/nixos/modules/security/auditd.nix), and it turns out that `boot.kernelParams = [ "audit=1" ];` is set when `security.auditd` is enabled instead of `security.audit`. 

So, `security.audit` is only responsible for initializing `audit.rules`. 

Honestly, the current implementation is quite messy.
