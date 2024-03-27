From: "lowercasename" <lowercasename@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.trackpoint.sensitivity setting being ignored (but hardware.trackpoint.speed set correctly!)
Date: Wed, 27 Mar 2024 11:10:19 +0000
Message-ID: <299468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299468
X-GitHub-Login: lowercasename
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've got the following rules in `configuration.nix`:

```
  hardware.trackpoint = {
    enable = true;
    speed = 60;
    sensitivity = 128;
  };
```

After running `nixos-rebuild switch`, I see the following rule added in `/run/current-system/etc/udev/rules.d/99-local.rules`:

```
ACTION=="add|change", SUBSYSTEM=="input", ATTR{name}=="TPPS/2 IBM TrackPoint", ATTR{device/speed}="60", ATTR{device/sensitivity}="128"
```

On reboot, I can see the following values:

```
$ cat /sys/devices/platform/i8042/serio1/serio2/sensitivity 
200
$ cat /sys/devices/platform/i8042/serio1/serio2/speed
60
```

If I remove the rules from `configuration.nix` and restart, I've got the following values:

```
$cat /sys/devices/platform/i8042/serio1/serio2/sensitivity 
200
$ cat /sys/devices/platform/i8042/serio1/serio2/speed 
97
```

It looks like `speed` is being set as expected and returns to defaults otherwise, but `sensitivity` stays locked at `200`.

### Expected behavior

With the above rules, I expect `speed` to be set to 60 and `sensitivity` to be set to 128.

### Additional context

I'm using a ThinkPad X220 running NixOS unstable, and Wayland. There's a previous bug report here but I'm not sure how relevant it is now: https://github.com/NixOS/nixos-hardware/issues/56

### Notify maintainers

@thillux 
@nikstur 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre601756.44d0940ea560`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299468
