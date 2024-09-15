From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam System Report crashes
Date: Sun, 15 Sep 2024 17:45:41 +0000
Message-ID: <342113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342113
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When i run the Steam System Report the UI crashes after some seconds.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Steam from Terminal (to see output)
2. Click Help ->System Report in Steam UI
3. Wait until the UI crashes, leaving 17 processes running in the background (you have to kill them manually to start Steam again)

### Expected behavior
No crash

### Additional context

Happens with Steam stable and beta.
I don't had this issue before updating to NixOS 24.05.

The terminal output shows these issues:
```
...
sh: line 1: wpctl: command not found
[2024-09-15 18:37:55] Background update loop checking for update. . .
[2024-09-15 18:37:55] Checking for available updates...
[2024-09-15 18:37:55] Downloading manifest: https://client-update.akamai.steamstatic.com/steam_client_ubuntu12
[2024-09-15 18:37:55] Manifest download: send request
[2024-09-15 18:37:55] Manifest download: waiting for download to finish
[2024-09-15 18:37:58] Manifest download: finished
[2024-09-15 18:37:58] Download skipped: /steam_client_ubuntu12 version 1726256783, installed version 1726256783, existing pending version 0
[2024-09-15 18:37:58] Nothing to do
Timeout calling process LD_LIBRARY_PATH="$SYSTEM_LD_LIBRARY_PATH" PATH="$SYSTEM_PATH" journalctl -b 0

Timeout calling process LD_LIBRARY_PATH="$SYSTEM_LD_LIBRARY_PATH" PATH="$SYSTEM_PATH" journalctl -b 0
src/steamUI/spewmanager.cpp (184) : Assertion Failed: Error: Timeout calling process LD_LIBRARY_PATH="$SYSTEM_LD_LIBRARY_PATH" PATH="$SYSTEM_PATH" journalctl -b 0

src/steamUI/spewmanager.cpp (184) : Assertion Failed: Error: Timeout calling process LD_LIBRARY_PATH="$SYSTEM_LD_LIBRARY_PATH" PATH="$SYSTEM_PATH" journalctl -b 0

assert_20240915183809_43.dmp[389411]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240915183809_43.dmp
assert_20240915183809_43.dmp[389411]: Finished uploading minidump (out-of-process): success = no
assert_20240915183809_43.dmp[389411]: error: SSL peer certificate or SSH remote key was not OK
assert_20240915183809_43.dmp[389411]: file ''/tmp/dumps/assert_20240915183809_43.dmp'', upload no: ''SSL peer certificate or SSH remote key was not OK''
reaping pid: 388908 -- CJobMgr::m_Work
BuildCompleteAppOverviewChange: 351 apps
RegisterForAppOverview 1: 12ms
```
>wpctl

I think i don't use PipeWire

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9, NixOS, 24.05 (Uakari), 24.05.4847.44a71ff39c18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342113
