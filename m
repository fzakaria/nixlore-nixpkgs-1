From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-pcrlock cannot find upstream *.pcrlock files due to hardcoded /usr reference
Date: Fri, 15 Nov 2024 13:51:21 +0000
Message-ID: <356178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356178
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
systemd-pcrlock, a tool to create TPM policies, ships some pre-generated `.pcrlock` files for common TPM event log entries. Sadly, it hardcodes `/usr/lib/pcrlock.d` and `/usr/local/lib/pcrlock.d` in [its code](https://github.com/systemd/systemd/blob/4b20ae9a0e914e61d6bac095e5fc9664510ac03e/src/pcrlock/pcrlock.c#L1793), making it not recognize common event log entries on NixOS.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Run `systemd-pcrlock log --json=pretty | jq ".log[] | select(.component == null)"` on a system equipped with a TPM 2.0
2. Observe some generic entries (such as the separator on PCR 7) having their `component` field as `null` due to the corresponding `*.pcrlock` files not being present
3. [OPTIONAL] Additionally, observe `systemd-pcrlock predict` throwing away entries like PCR 7 despite `systemd-pcrlock lock-secureboot-policy` and `systemd-pcrlock lock-secureboot-authority` commands creating their `*.pcrlock` files, hinting at some components in certain PCRs not being recorded 

## Expected behavior
NixOS should either patch systemd-pcrlock to avoid this issue, or symlink vendor `*.pcrlock` files into `/etc`, allowing system administrators to append their own.

## Additional context
We may want to file an upstream issue about this. We might not. I don't know whether we should, since this problem only occurs when deviating from FHS.

## Notify maintainers
@flokli @kloenk (systemd maintainers)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356178
