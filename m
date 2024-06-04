From: "imchairmanm" <imchairmanm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: corefonts
Date: Tue, 04 Jun 2024 10:15:18 +0000
Message-ID: <317159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317159
X-GitHub-Login: imchairmanm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build corefonts
```
NIXPKGS_ALLOW_UNFREE=1 nix build --impure corefonts
```
### Build log
```
trying https://downloads.sourceforge.net/corefonts/webdin32.exe
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0   162    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (56) The requested URL returned error: 429

trying https://prdownloads.sourceforge.net/corefonts/webdin32.exe
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0   162    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (56) The requested URL returned error: 429

trying https://netcologne.dl.sourceforge.net/sourceforge/corefonts/webdin32.exe
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M100   138  100   138    0     0   1033      0 --:--:-- --:--:-- --:--:--  1037
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0   162    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (56) The requested URL returned error: 429

trying https://versaweb.dl.sourceforge.net/sourceforge/corefonts/webdin32.exe
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M100   154  100   154    0     0    218      0 --:--:-- --:--:-- --:--:--   218^M100   154  100  >
^M  0   162    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (56) The requested URL returned error: 429

trying https://freefr.dl.sourceforge.net/sourceforge/corefonts/webdin32.exe
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0   304    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0   162    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (56) The requested URL returned error: 429

trying https://osdn.dl.sourceforge.net/sourceforge/corefonts/webdin32.exe
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M100   162  100   162    0     0    268      0 --:--:-- --:--:-- --:--:--   268^M100   162  100  >
^M  0   162    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (56) The requested URL returned error: 429
error: cannot download webdin32.exe from any mirror
```
### Additional context

This package fails to build because all of the sourceforge mirrors all return "429 Too Many Requests" after making a certain number of requests.  I'm not sure if the package needs to add a delay, find a different download host, or something else entirely.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.11 (Vicuña), 24.11.20240531.57610d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5jgh89kgmrb687c254wxdac4cj5hqjw8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317159
