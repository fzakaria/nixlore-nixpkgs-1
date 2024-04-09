From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus-broker fails to start
Date: Tue, 09 Apr 2024 06:59:59 +0000
Message-ID: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Presumably a result of https://github.com/NixOS/nixpkgs/pull/299812

I noticed that one of my servers that has `system.autoUpgrade.enable = true;` failed to perform its update/switch.

I have rolled back to the previous working configuration and followed the instructions in https://discourse.nixos.org/t/would-it-be-feasible-to-make-dbus-broker-the-default-dbus-implementation/41760/20 to not switch the live system, but after boot the new `dbus-broker` service fails anyway:

```
$ sudo systemctl status --failed
× dbus-broker.service - D-Bus System Message Bus
     Loaded: loaded (/etc/systemd/system/dbus-broker.service; enabled; preset: enabled)
    Drop-In: /nix/store/9z7ykk0lf37nzy0l1qdaqib1dpxp6j2f-system-units/dbus-broker.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Wed 2023-12-06 21:38:40 CET; 4 months 2 days ago
   Duration: 8ms
TriggeredBy: × dbus.socket
       Docs: man:dbus-broker-launch(1)
    Process: 1349 ExecStart=/nix/store/xp5gvw55ga4cs2vkj45vlyks75ppdbkl-dbus-broker-35/bin/dbus-broker-launch --scope system --audit (code=exited, status=1/FAILURE)
   Main PID: 1349 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 35ms

Notice: journal has been rotated since unit was started, output may be incomplete.

× dbus.socket - D-Bus System Message Bus Socket
     Loaded: loaded (/etc/systemd/system/dbus.socket; linked; preset: enabled)
     Active: failed (Result: service-start-limit-hit) since Wed 2023-12-06 21:38:40 CET; 4 months 2 days ago
   Duration: 1.847s
   Triggers: ● dbus-broker.service
     Listen: /run/dbus/system_bus_socket (Stream)

Notice: journal has been rotated since unit was started, output may be incomplete.
```

While in this state, I cannot switch configurations (and do some other things) because of `Failed to connect to bus: Connection refused`.

An obvious workaround is to set `services.dbus.implementation = "dbus";` but I'd rather not have to confront this problem again in the future when I've forgotten all about it.

Curiously, another server has updated just fine. Main differences I can think of (although I can't think how they relate to dbus) is that the working one is `x86_64-linux`, while the broken one is a Raspberry Pi (`aarch64-linux`), and that the broken one uses an ephemeral root file system.

### Notify maintainers

@LDprg @peterhoeg 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20240406.ff0dbd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302771
