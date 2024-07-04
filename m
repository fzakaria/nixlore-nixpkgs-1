From: "pinarruiz" <pinarruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use fingerprint for reader `10a5:9800`
Date: Thu, 04 Jul 2024 17:29:39 +0000
Message-ID: <324624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324624
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon following [Fingerprint Scanner](https://wiki.nixos.org/wiki/Fingerprint_scanner), I try to enroll and I get the following error:

> Impossible to enroll: GDBus.Error:net.reactivated.Fprint.Error.NoSuchDevice: No devices available

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
{ pkgs, ... }: {
  systemd.services.fprintd = {
    wantedBy = [ "multi-user.target" ];
    serviceConfig.Type = "simple";
  };

  services.fprintd = {
    enable = true;
    tod = {
      enable = true;
      driver = pkgs.libfprint-2-tod1-goodix-550a;
    };
  };
}
```
Then rebuild and switch (I rebooted just in case), then run:
```console
sudo fprintd-enroll
```
This is probably related to missing libraries or drivers.

### Expected behavior
The fingreprint enroll process starts.

### Additional context
This is a Lenovo Thinkpad E16 (`LENOVO 21JN00D3SP`).
On `lsusb` th device looks like:
```console
Bus 001 Device 002: ID 10a5:9800 FPC FPC Sensor Controller L:0002 FW:27.26.23.31
```
### Notify maintainers

Based on https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix#L43: @utkarshgupta137

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.20240702.706eef5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/0z4i8wyg3ymm7kkb1gk2wyh08x230c6z-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324624
