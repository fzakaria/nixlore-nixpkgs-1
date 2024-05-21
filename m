From: "jiricmi" <jiricmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Connect Monero wallet with Trezor safe 3
Date: Tue, 21 May 2024 19:48:07 +0000
Message-ID: <313470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313470
X-GitHub-Login: jiricmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hello everyone,
I am using monero wallet on nixos and i wanted to create new monero hw wallet with Trezor safe 3.
There is tutorial on trezor website. But when i select trezor version and click create wallet, it fails because Trezor was not found.
configure.nix
```
services.trezord.enable = true;
services.udev.packages = with pkgs; [ trezor-udev-rules ];
environment.systemPackages = with pkgs; [
  trezor-suite
  trezorctl
  monero-gui
];
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open monero-gui
2. Create new hardware wallet
3. select Trezor safe 3

### Expected behavior
Create monero wallet with trezor

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/47174563/39ef8c02-ff45-41ae-89c1-076a9714dbe2)


### Additional context
I also tried cli version of monero wallet, with same result.
I normally use trezor suite and it works. I tried with feather wallet, and it works.
I posted this on nixos discourse and @rnhmjoj asked me to create issue here and ping @prusnak .
Reply by @rnhmjoj on discourse.
```
You should open an issue in Nixpkgs on github and ping me and prusnak.
I maintain the monero packages, but I don’t have a trezor so I can’t really test it.
I just noticed that trezor support may have been accidentally [disabled 1](https://cache.nixos.org/log/9vmcd2l1jsm3116fvflxhqzkkd31i0rv-monero-cli-0.18.3.3.drv) at build time. I’ll look into this as soon as I have time.
```
Add any other context about the problem here.

### Notify maintainers
@prusnak 
@rnhmjoj 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.26, NixOS, 24.05 (Uakari), 24.05.20240410.1042fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/r1g09wfd968168f6drdl7agfaf3msik4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313470
