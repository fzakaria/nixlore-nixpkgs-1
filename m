From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensnitch{,-ui,ebpf}: is very broken
Date: Sun, 22 Jun 2025 20:58:38 +0000
Message-ID: <419093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419093
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, opensnitch is very broken in various ways.
Fixing it is non-trivial, and needs a bit more tracking than just a PR. And, ideally, documentation about what is broken and the fixes in progress.

Broken:
- `opensnitch-ebpf` kernel module is missing passthru tests
- `opensnitch-ebpf` kernel module maintainers are not the same as for opensnitch
- `opensnitch` nixos module has inconsistent maintainer list
- `opensnitch` nixos VM test does not check the backend actually being used is the same as defined in config, meaning even when `proc` fallback takes effect the test passes
- `opensnitch` nixos VM test does not check for successful ebpf module loading
- `opensnitch` nixos VM test does not check for presence of audit rules
- `opensnitch-ui` does not correctly display information on 4 digit version string: https://github.com/NixOS/nixpkgs/issues/418773
- `opensnitchd` systemd service is missing `audit` package in its `$PATH` when monitoring method is `audit`
- `audit` monitoring method relies on `audisp-af_unix` plugin in `auditd`
  - `auditd` does not support plugins on nixos yet
  - making `auditd` support plugins either needs a patch (ideally upstream) to allow symlinks for the plugin config file: https://github.com/linux-audit/audit-userspace/blob/3ab32ecd9924ed0cd4f41a05ff91594b30fe0a25/audisp/audispd.c#L121-L122

There might be more problems, these are the problems i have identified so far.

cc @onny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419093
