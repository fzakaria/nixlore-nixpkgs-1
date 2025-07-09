From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Could not acquire lock
Date: Wed, 09 Jul 2025 18:06:01 +0000
Message-ID: <398370.c3053552599@nixpkgs.nixlore.dev>
In-Reply-To: <398370@nixpkgs.nixlore.dev>
References: <398370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398370#issuecomment-3053552599
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes the lock is held indefinitely. I've never had an issue with deploy-rs leaving hanging locks, this is completely new. I've had a deploy running for almost 24 hours now:

```
> ps aux | grep switch-to
root        4550  0.0  0.0   8400  2012 ?        S    Jul08   0:13 /nix/var/nix/profiles/system/bin/switch-to-configuration switch
```

Last switch outputs:

```
reloading the following units: boot.mount, dbus.service, reload-systemd-vconsole-setup.service
restarting the following units: nix-daemon.service, sshd.service, systemd-udevd.service
starting the following units: logrotate-checkconf.service, network-setup.service, resolvconf.service, systemd-modules-load.service, systemd-sysctl.service
```

`systemctl --failed` only shows an unrelated restic backup service that failed. The rest seems fine. Network is online, ssh is reachable, all services are online.

```
> nixos-rebuild list-generations                                                                                                   
Generation   Build-date           NixOS version              Kernel   Configuration Revision  Specialisation
319 current  2025-07-08 14:35:26  25.05.20250705.29e2900     6.6.51                           *
318          2025-07-08 14:10:22  25.05.20250705.29e2900     6.6.51                           *
```

The only generations listed here are from before said deployment. The new generation is never added (should be kernel > v6.12)

If I Ctrl+C out of the deployment process deploy-rs exist with code `130`.

A new deployment with exactly the same config shows the following:

```
[..]
⭐ ℹ️ [activate] [INFO] Activating profile
Could not acquire lock
⭐ ❌ [activate] [ERROR] The activation script resulted in a bad exit code: Some(11)
🚀 ❌ [deploy] [ERROR] Activating over SSH resulted in a bad exit code: Some(1)
🚀 ❌ [deploy] [ERROR] Failed to deploy profile to node pie: Activating over SSH resulted in a bad exit code: Some(1)
```

I'm now deploying the same config system but with `switch-to-configuration-ng` overlayed from https://github.com/NixOS/nixpkgs/pull/422798 it's gonna take a while to build rust on a pi tho 🐌
