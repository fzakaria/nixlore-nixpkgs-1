From: "Linux-DADDY" <Linux-DADDY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Vivaldi SnapShot
Date: Thu, 28 Nov 2024 07:53:23 +0000
Message-ID: <359764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359764
X-GitHub-Login: Linux-DADDY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

Install the Vivaldi with snapshot version enabled, like this, I've used Home Manager here.
```
(vivaldi.override {
   proprietaryCodecs = true;
   enableWidevine = true;
   isSnapshot = true;
   # kerberosSupport = true;
})
```## Build log

Build Log
```
building the system configuration...
error: builder for '/nix/store/dir9qihkfvbq5iimn8f44w6gi3w4ygjl-vivaldi-snapshot_7.0.3495.6-1_amd64.deb.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://downloads.vivaldi.com/snapshot/vivaldi-snapshot_7.0.3495.6-1_amd64.deb
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download vivaldi-snapshot_7.0.3495.6-1_amd64.deb from any mirror
       For full logs, run 'nix log /nix/store/dir9qihkfvbq5iimn8f44w6gi3w4ygjl-vivaldi-snapshot_7.0.3495.6-1_amd64.deb.drv'.
error: 1 dependencies of derivation '/nix/store/dm0d7gwq1ibqfa5c3bmfkz85bcwq2ks6-vivaldi-7.0.3495.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1c5lrg7dwp6cz2ad7vpwrw7375jqjpf4-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wry4111nr5lj3vky4dm6rsfhxcmplszs-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z00yk2dydmz1lk52qjzg7y73xbc3d2gr-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iij8iamb8binkfshqh8flbfss6nxa5s3-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xpx0ci7mlbjvd9p7xmyswslssmri5kjw-nixos-system-NIX-DADDY-24.11.20241116.057f63b.drv' failed to build
```
## Additional context

The Vivaldi Snapshot package which is nix trying to pull is not even up to date, It's an archived version right now. [Here is the vivaldi's archive link for all the versions](https://vivaldi.com/download/archive/?platform=linux)

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241116.057f63b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`
## Notify maintainers
@otwieracz
@badmutex

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359764
