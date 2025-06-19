From: "TheAwesomeHwyh" <TheAwesomeHwyh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: EXWM: Fails to build or install window manager
Date: Thu, 19 Jun 2025 21:12:25 +0000
Message-ID: <418270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418270
X-GitHub-Login: TheAwesomeHwyh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

EXWM fails to build on NixOS. Adding `  # Enable EXWM
  services.xserver.windowManager.exwm.enable = true;` to my configuration.nix file and then running `sudo nixos-rebuild switch` fails with error code 1. It seems to be trying to download EXWM from [ELPA](https://elpa.gnu.org/devel/exwm-0.33.0.20250319.185706.tar
) but it returns a 404 error. I use [Spacemacs](https://www.spacemacs.org/) for my Emacs config, but I don't think that's causing this...

Here is my `.spacemacs` file in case that is the cause of this (note that I had to change the file extension to `.txt:` in order to upload it to GitHub. Make sure to rename the file to `.spacemacs` and put it in your ~ home directory in order to reproduce this. My Spacemacs config has the "fira-code" font as a dependency, though I doubt this is causing it.

Apologies if this is my fault or is my own error. I am new to Nix.

[spacemacs.txt](https://github.com/user-attachments/files/20825582/spacemacs.txt)



### Steps to reproduce

Steps for reproducing it are self explanatory. Simply add `  # Enable EXWM
  services.xserver.windowManager.exwm.enable = true;` to your `configuration.nix` and run `sudo nixos-rebuild switch.`

Make sure that GNU Emacs is installed on your machine.

### Expected behaviour

It should have added EXWM as a window manager for my NixOS system

### Screenshots

_No response_

### Relevant log output

```console
$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
these 23 derivations will be built:
  /nix/store/zbis8an6zv38gr65hw9r88flxi2xmn4w-exwm-0.33.0.20250319.185706.tar.drv
  /nix/store/v5in647idckzig07hgv2imgwfnlkz1vr-emacs-exwm-0.33.0.20250319.185706.drv
  /nix/store/g4gr2h1yrkns3k2h9rad97r0c1qvxrw5-emacs-packages-deps.drv
  /nix/store/42c9vhdh0a77hn4b6iz8pwb1nmk48a4c-emacs-with-packages-30.1.drv
  /nix/store/s804flhaznkym87n8gry8wq821fiqma5-system-path.drv
  /nix/store/vr53jdicawf0m6kjfr4dnvxw7gx9ixx8-dbus-1.drv
  /nix/store/vvl1ppgpv70pgzi8v2xhp7jds8z3prw1-X-Restart-Triggers-dbus.drv
  /nix/store/1334mrajpkmcf9zj830qgaz06pr5lbqh-unit-dbus.service.drv
  /nix/store/1ramjsmjpgh597s8gvmpy4zha0lyi3rc-X-Restart-Triggers-polkit.drv
  /nix/store/5z7lrjvnmbalv6hlncfnc04685lfplcy-user-units.drv
  /nix/store/6lq0n71768ryrfi6lj86gdhjp05vimbd-unit-accounts-daemon.service.drv
  /nix/store/6vpfp705l6gx5cv3bdckvi84p1hs9d44-xsession.drv
  /nix/store/apvwcddfrihiqvvx4liz9x6kzaj153im-unit-polkit.service.drv
  /nix/store/d6qnnf1qsk5wxvy9snzqp9l9hjw1cqc8-none+exwm-xsession.drv
  /nix/store/cqjivhjm1pm6p6g3b7i5jrb8gpibwv1g-desktops.drv
  /nix/store/av7d1grjk7gcpp4g8phk86ziymw0jkjv-unit-display-manager.service.drv
  /nix/store/lpplvvn0xrwxx4886a7ixkxhfv8dd92g-set-environment.drv
  /nix/store/nrqm3i6yg1svh8ifcqxhxqn1nrg19a2l-etc-profile.drv
  /nix/store/sh0pjjk7pnrxma20hbf2gxyy2yffd94p-etc-pam-environment.drv
  /nix/store/qv1mwv53wf9xgyblvfhrky0y9cqckbsh-unit-dbus.service.drv
  /nix/store/vbarj53b8b2042ym1fgxqw351bhg9kkx-system-units.drv
  /nix/store/skfhqyb7fyc3rk5j150lzy8hj8pxp17n-etc.drv
  /nix/store/fabkf0m4cf5d0q4k0rr1wb3c3yl89z4l-nixos-system-nixos-25.05.804219.36ab78dab7da.drv
building '/nix/store/zbis8an6zv38gr65hw9r88flxi2xmn4w-exwm-0.33.0.20250319.185706.tar.drv'...

trying https://elpa.gnu.org/devel/exwm-0.33.0.20250319.185706.tar
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://elpa.gnu.org/devel/exwm-0.33.0.20250319.185706.tar.lz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download exwm-0.33.0.20250319.185706.tar from any mirror
error: builder for '/nix/store/zbis8an6zv38gr65hw9r88flxi2xmn4w-exwm-0.33.0.20250319.185706.tar.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/v5in647idckzig07hgv2imgwfnlkz1vr-emacs-exwm-0.33.0.20250319.185706.drv' failed to build
error: 1 dependencies of derivation '/nix/store/42c9vhdh0a77hn4b6iz8pwb1nmk48a4c-emacs-with-packages-30.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s804flhaznkym87n8gry8wq821fiqma5-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6vpfp705l6gx5cv3bdckvi84p1hs9d44-xsession.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fabkf0m4cf5d0q4k0rr1wb3c3yl89z4l-nixos-system-nixos-25.05.804219.36ab78dab7da.drv' failed to build
```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.804219.36ab78dab7da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/g1gz2fc8zwbw4lj2hxkia85m5qpwfgmc-nixos-25.05/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418270
