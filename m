From: "NeoTheFox" <NeoTheFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: service.cfdyndns fails with "missing field `multiple_railguns_allowed` at line 1 column 513"
Date: Tue, 02 Jul 2024 07:56:49 +0000
Message-ID: <323969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323969
X-GitHub-Login: NeoTheFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
cfdyndns seems to have an issue during normal execution.
This issue is fixed [upstream](https://github.com/nrdxp/cfdyndns/commit/a05d04660cbcba894748b7751ef2e6a85bc277a0), but requires a package version bump to v0.2.1

```
Jul 02 10:55:07 server1 systemd[1]: Started CloudFlare Dynamic DNS Client.
Jul 02 10:55:08 server1 cfdyndns-start[76304]:  INFO  cfdyndns::ip > **********
Jul 02 10:55:09 server1 cfdyndns-start[76304]: Error: error decoding response body: missing field `multiple_railguns_allowed` at line 1 column 513
Jul 02 10:55:09 server1 systemd[1]: cfdyndns.service: Main process exited, code=exited, status=1/FAILURE
Jul 02 10:55:09 server1 systemd[1]: cfdyndns.service: Failed with result 'exit-code'.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable cfdyndns on a NixOS 24.05

### Expected behavior
The process executes and exits with no errors

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.2355.d032c1a6dfad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(neothefox): `""`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323969
