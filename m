From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hostnamectl hostname --static` should be allowed
Date: Thu, 01 Feb 2024 06:47:23 +0000
Message-ID: <285464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285464
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`hostnamectl hostname --static` is currently [blocked](https://github.com/NixOS/nixpkgs/blob/32cf02a2607143d94c565c068b73fe45fd57c3a0/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch#L13-L26).

There are valid use-cases for this tool on NixOS, though. I, for example, want to set the static hostname dynamically based on system properties. The transient hostname is [not used by NetworkManager for DHCP requests](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/issues/164), which is why the static hostname must be used.

### Steps To Reproduce

A service like the following does not currently work.

```nix
{
  networking.hostName = "";
  systemd.services.set-hostname = {
    wants = [ "network-pre.target" ];
    before = [ "network-pre.target" ];
    wantedBy = [ "multi-user.target" ];
    path = with pkgs; [ coreutils ];
    script = ''
      hostnamectl hostname --static "$(sha256sum /sys/devices/virtual/dmi/id/board_serial | cut --characters=-8)"
    '';
    serviceConfig.Type = "oneshot";
  };
}
```

### Expected behavior

`hostnamectl hostname --static` should not fail.

### Notify maintainers

@NixOS/systemd

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.104, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285464
