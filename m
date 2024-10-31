From: "LukaDeka" <LukaDeka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Thu, 31 Oct 2024 16:41:12 +0000
Message-ID: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657
X-GitHub-Login: LukaDeka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. I'm trying to upgrade from `24.05` `seaf-server` (version 10.0.1) to `unstable` `seaf-server` (version 11.0.12)
2. To do this, I added this line:
```nix
services.seafile.seafilePackage = inputs.unstable.legacyPackages.${pkgs.system}.seahub;
```
`nixos-rebuild switch --flake ...` upgrade fails, "Unsupported upgrade"
> Note: `unstable` version of `seaf-server` doesn't have this `seafilePackage` option, but rather `seahubPackage`

3. Fails to build, `Unsupported upgrade`
4. The script `/nix/store/raqv80n05afz6jsphdyn21a34cg4xcfd-unit-script-seaf-server-pre-start/bin/seaf-server-pre-start` doesn't mention version upgrading from version `10`.
5. I couldn't configure the `24.05` version, so I don't want to upgrade. But rather, I just want to install the `unstable` version.

The latest version of my NixOS config is available on my GitHub
> https://github.com/LukaDeka/nixos

### Build log
```
seaf-server.service - Seafile server
     Loaded: loaded (/etc/systemd/system/seaf-server.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Thu 2024-10-31 16:57:52 CET; 237ms ago
    Process: 101722 ExecStartPre=/nix/store/raqv80n05afz6jsphdyn21a34cg4xcfd-unit-script-seaf-server-pre-start/bin/seaf-server-pre-start (code=exited, status=1/FAILURE)

Okt 31 16:57:52 berlin systemd[1]: Starting Seafile server...
Okt 31 16:57:52 berlin seaf-server-pre-start[101722]: Unsupported upgrade
Okt 31 16:57:52 berlin systemd[1]: seaf-server.service: Control process exited, code=exited, status=1/FAILURE
Okt 31 16:57:52 berlin systemd[1]: seaf-server.service: Failed with result 'exit-code'.
Okt 31 16:57:52 berlin systemd[1]: Failed to start Seafile server.
```
### Additional context

Using nix-flakes

### Notify maintainers
@greizgh
@schmittlauch
@melvyn2

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.05 (Uakari), 24.05.20241026.cd3e883`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/pq1m6x5ilkm3s841g0z0vyrqvmbxc21v-source`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352657
