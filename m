From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbork journals audit logs and introduce audit option
Date: Mon, 17 Feb 2025 11:51:04 +0000
Message-ID: <379629.c2662890300@nixpkgs.nixlore.dev>
In-Reply-To: <379629@nixpkgs.nixlore.dev>
References: <379629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379629#issuecomment-2662890300
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed feedback. some thoughts below:

> This merge was brought to my attention as the routine upgrade introduced a new unit: systemd-journald-audit.socket.

It is not new it was actually in NixOS since forever; but due to a packaging bug was accidentally removed again a few releases ago. 

> If security.audit is enabled but security.auditd is not, then systemd-journald-audit.socket should be enabled.

Unfortunately this is not going to work.  `systemd-journald-audit.socket` without auditd is buggy.  It will spam `/dev/kmesg` as the kernel gets angry that nobody is listening on the unicast netlink socket and sends all audit logs to the console as a fallback. 

https://github.com/systemd/systemd/issues/15324 for details.  Unfortunately the whole ordeal is a bit of a mess. But the way Upstream systemd intends this to work is that `auditd` is the primary listener of audit events on the unicast netlink socket, whilst journald is a secondary consumer on the multicast netlink socket.  Logs appearing both in `/var/log/audit` and in the journal is intended upstream behavior.

Basically there's a choice between.  "logs in both journald and kmesg", "logs in both journald and auditd"   or "disable the socket completely and only log to auditd".

Logs in kmesg is highly undesirable as they get printed to console and thus mess things up like the minimal installer image so it's the option I want to avoid at all cost.

However I agree that we should introduce a knob that have people be able to enable and disable `systemd-journald-audit.socket` for people who are only interested in having the logs in `/var/log/audit` and have `journald` completely out of the loop.
