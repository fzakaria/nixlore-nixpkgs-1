From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: monado: monado.service has an invalid ExecStart binary path
Date: Fri, 23 Feb 2024 14:34:33 +0000
Message-ID: <290899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290899
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The service unit file packaged by `monado` references an invalid path for the `monado-service` binary:
```ini
...
[Service]
ExecStart=/nix/store/71nr70qm929x9b6fd0y2bmd4mxdc699a-monado-unstable-2024-01-02//nix/store/71nr70qm929x9b6fd0y2bmd4mxdc699a-monado-unstable-2024-01-02/bin/monado-service
...
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Build monado
2. Inspect `ExecStart` of the file `lib/systemd/user/monado.service`

### Expected behavior
```ini
...
[Service]
ExecStart=/nix/store/71nr70qm929x9b6fd0y2bmd4mxdc699a-monado-unstable-2024-01-02/bin/monado-service
...
```
### Additional context
The source of the service file references `@service_path@`[[1]] which is substituted by `$<TARGET_FILE:monado-service>` in the CMake file[[2]].

Installing the service file works as expected, but perhaps `$<TARGET_FILE:tgt>` also includes `CMAKE_INSTALL_PREFIX` in the full path?

I wonder if this issue also occurs in other CMake repos but was yet unnoticed.

### Notify maintainers

@Scrumplex @expipiplus1 @prusnak

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5-zen1, NixOS, 24.05 (Uakari), 24.05.20240221.0e74ca9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(scrumplex): `""`
 - nixpkgs: `/etc/nix/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[1]: https://gitlab.freedesktop.org/monado/monado/-/blob/82f3264d88a1de7e94a2d1f021cdb5f9ce308857/src/xrt/targets/service/monado.in.service#L11
[2]: https://gitlab.freedesktop.org/monado/monado/-/blob/82f3264d88a1de7e94a2d1f021cdb5f9ce308857/src/xrt/targets/service/CMakeLists.txt#L27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290899
