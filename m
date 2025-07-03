From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config/sysctl: enable common TOCTOU vulnerability mitigations
Date: Thu, 03 Jul 2025 12:20:09 +0000
Message-ID: <391473.c3032061393@nixpkgs.nixlore.dev>
In-Reply-To: <391473@nixpkgs.nixlore.dev>
References: <391473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391473#issuecomment-3032061393
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems sensible to me.

Some other sources:

* [CISA - Hardening](https://github.com/cisagov/ansible-role-hardening-2/blob/3cef4cb8b44a7fef7e9794af01d8a671c14d8ede/defaults/main/sysctl.yml#L50-L53)
  * Missing `fs.protected_regular`, adds `fs.suid_dumpable`
* [ANSSI (French National Information Security Agency) - GNU/Linux Configuration Recommendations](https://cyber.gouv.fr/sites/default/files/document/linux_configuration-en-v2.pdf)
  * Includes these settings + `fs.suid_dumpable`
* [Open SCAP - Guide to the Secure Configuration of Red Hat Enterprise Linux 9](https://static.open-scap.org/ssg-guides/ssg-rhel9-guide-anssi_bp28_intermediary.html#xccdf_org.ssgproject.content_rule_sysctl_fs_protected_fifos)
  * Includes these settings + `fs.suid_dumpable`
* [Sysdig - Kernel Parameters blog post](https://sysdig.com/blog/kernel-parameters-falco/#which)
  * Includes these settings + `fs.suid_dumpable`

`fs.suid_dumpable` defaults to `0` anyway but may still be worth adding just for coverage/visibility. Also covered by disabling all coredumps.

Also could do with a merge conflict resolution and maybe some release notes just to be safe.
