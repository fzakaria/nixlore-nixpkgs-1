From: "nicobonada" <nicobonada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tlp-1.7.0: fails to start - systemctl complains about the service file
Date: Sat, 19 Oct 2024 12:40:42 +0000
Message-ID: <349759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349759
X-GitHub-Login: nicobonada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
systemd doesn't start the tlp service due to bad configuration

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable the tlp module and run `nixos-rebuild switch`. I have the following settings
```nix
    tlp.enable = true;
    tlp.settings = {
      DEVICES_TO_DISABLE_ON_STARTUP = "bluetooth";
      USB_ALLOWLIST = "32ac:0002"; # Framework HDMI adapter
    };
```
### Expected behavior
systemd doesn't complain and tlp starts properly

### Screenshots
`systemctl status tlp.service` output:

![image](https://github.com/user-attachments/assets/25e277b0-f599-42d4-a187-8b50a41273b6)

Here is what the generated `tlp.service` file looks like:
```
[Unit]
X-Restart-Triggers=/nix/store/87jaa07lhsm9kj4h2d2xwc4f3yi3h3a5-X-Restart-Triggers-tlp

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/i67wkd0y4yg008hsqscj4pxwvahv6yzq-glibc-locales-2.40-36/lib/locale/locale-archive"
Environment="PATH=/nix/store/ph44jcx3ddmlwh394mh1wb7f1qigxqb1-coreutils-9.5/bin:/nix/store/yb8icljkwhk5lla4nci3myndq2m4ywly-findutils-4.10.0/bin:/nix/store/lvnwdmnjm7nvaq0a3vhvvn46iy4ql7gr-gnugrep-3.11/bin:/nix/store/yd9vbyhbxx62j0cyhd6v0iacz11nxpvc-gnused-4.9/bin:/nix/store/xg6f0c5pchmc2jq84s4np19j1rnn90mn-systemd-256.6/bin:/nix/store/ph44jcx3ddmlwh394mh1wb7f1qigxqb1-coreutils-9.5/sbin:/nix/store/yb8icljkwhk5lla4nci3myndq2m4ywly-findutils-4.10.0/sbin:/nix/store/lvnwdmnjm7nvaq0a3vhvvn46iy4ql7gr-gnugrep-3.11/sbin:/nix/store/yd9vbyhbxx62j0cyhd6v0iacz11nxpvc-gnused-4.9/sbin:/nix/store/xg6f0c5pchmc2jq84s4np19j1rnn90mn-systemd-256.6/sbin"
Environment="TZDIR=/nix/store/4isk5ynprzbw7ddbj5rq5ag9a6xbl66f-tzdata-2024b/share/zoneinfo"

[Install]
WantedBy=multi-user.target
```
### Additional context
tlp-1.6.1 worked fine with the same settings.

### Notify maintainers

@abbradar
@lovesegfault

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                        
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(nico): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349759
