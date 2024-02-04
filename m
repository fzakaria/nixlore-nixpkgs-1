From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam unable to upload minidumps
Date: Sun, 04 Feb 2024 19:32:23 +0000
Message-ID: <286349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286349
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam unable to upload minidumps when a game crashes

### Steps To Reproduce
Steps to reproduce the behavior:
1. Cause a game to crash. I'm testing an issue with Half-Life 1 that crashes on loading when installed on a bcachefs partition. Steam installed on xfs.
2. Check /tmp/dumps/

nixos-unstable:
```
Sun Feb  4 04:48:23 2024 GMT: file ''/tmp/dumps/crash_20240203234823_2.dmp'', upload no: ''SSL peer certificate or SSH remote key was not OK''
Sun Feb  4 05:07:32 2024 GMT: file ''/tmp/dumps/assert_20240204000732_71.dmp'', upload no: ''SSL peer certificate or SSH remote key was not OK''
Sun Feb  4 05:30:49 2024 GMT: file ''/tmp/dumps/crash_20240204003048_2.dmp'', upload no: ''SSL peer certificate or SSH remote key was not OK''
Sun Feb  4 06:18:02 2024 GMT: file ''/tmp/dumps/crash_20240204011801_2.dmp'', upload no: ''SSL peer certificate or SSH remote key was not OK''
```
arch linux:
```
Sun Feb  4 05:07:33 2024 GMT: file ''/tmp/dumps/assert_20240204050732_233.dmp'', upload yes: ''CrashID=bp-68b65669-35f6-44ad-a384-c07242240203''
Sun Feb  4 05:09:08 2024 GMT: file ''/tmp/dumps/assert_20240204050906_33.dmp'', upload yes: ''CrashID=bp-898aecdd-8d72-4081-a8f0-b2d532240203''
```
### Expected behavior
Steam uploads minidump to Valve

### Additional context
This looks like a error message from curl, so possibly something to do with certificates in the runtime? I ran strace with steam but it didn't report anything useful during the crash.

Relevant nix config:
```
programs.steam.enable = true;
programs.mangohud.enable = true;
networking.networkmanager.enable = true;
  hardware = {
    opengl = {
      driSupport = true;
      driSupport32Bit = true;
    };
  };

```
### Notify maintainers

@jagajaga @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.15, NixOS, 24.05 (Uakari), 24.05.20240202.e92b601`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286349
