From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option request: system.autoUpgrade.fixedRandomDelay
Date: Wed, 10 Jan 2024 02:21:52 +0000
Message-ID: <279951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279951
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, `autoUpgrade` only supports passing a schedule of dates with or without a `randomizedDelaySec`.  This means that either:

1. Every machine that uses the same module will update simultaneously (`dates="04:40"; randomizedDelaySec="0";`)
2. You need to override the `dates` on every machine to something different (machine a is `dates="03:26"`, machine b is `dates="02:55"`, ...), which is manual effort
3. You can build jitter into it with a value of `randomizedDelaySec` greater than zero, but since every run re-rolls the randomness, updates can now be extremely non-uniform - for example, a system set to update daily with up to 23 hours of randomness may update twice within two hours, and then not for 46 hours.

Of course, all of (1)-(3) are adequate enough for most general circumstances.  However, systemd 247 introduced `FixedRandomDelay=true` which generates a stable random offset (up to `randomizedDelaySec`) which is different for each machine ID.  This allows for the consistent periodicity of (2) automatically instead of manually.

Please consider whether `system.autoUpgrade.fixedRandomDelay` (default `false`) would be an appropriate new option to add.

Until then, I'll be setting it myself through `systemd.timers.nixos-upgrade.timerConfig.FixedRandomDelay = true;`.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.10, NixOS, 24.05 (Uakari), 24.05.20240108.0ed96ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/etc/nixPath`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279951
