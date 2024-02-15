From: "CatakinSleepwalker" <CatakinSleepwalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect download link for Postman Version: 10.18.6 package
Date: Thu, 15 Feb 2024 04:59:00 +0000
Message-ID: <288957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288957
X-GitHub-Login: CatakinSleepwalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
An error occurs when running nix-shell -p postman (or nix-env or add postman in configuration.nix).
When building the package, a request to https://dl.pstmn.io/download/version/10.18.6/linux64 is returned with error code 404.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run nix-shell -p postman

### Expected behavior
Error: cannot download postman-10.18.6.tar.gz from any mirror

### Notify maintainers

@johnrichardrinehart

### Metadata

```console
[user@sleepwalker:~]$ nix-shell -p postman
these 2 derivations will be built:
  /nix/store/nzl4ag6cn13jzh8zbmsrg8sxi6vcri18-postman-10.18.6.tar.gz.drv
  /nix/store/zclfad3mxvvp9ksrzss4iczddh212js4-postman-10.18.6.drv
building '/nix/store/nzl4ag6cn13jzh8zbmsrg8sxi6vcri18-postman-10.18.6.tar.gz.drv'...

trying https://dl.pstmn.io/download/version/10.18.6/linux64
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download postman-10.18.6.tar.gz from any mirror
error: builder for '/nix/store/nzl4ag6cn13jzh8zbmsrg8sxi6vcri18-postman-10.18.6.tar.gz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://dl.pstmn.io/download/version/10.18.6/linux64
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download postman-10.18.6.tar.gz from any mirror
       For full logs, run 'nix-store -l /nix/store/nzl4ag6cn13jzh8zbmsrg8sxi6vcri18-postman-10.18.6.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/zclfad3mxvvp9ksrzss4iczddh212js4-postman-10.18.6.drv' failed to build

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288957
