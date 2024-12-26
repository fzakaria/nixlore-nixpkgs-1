From: "yashas3013" <yashas3013@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asusctl: Unknown interface 'org.asuslinux.Platform, possibly mismatching version of asusd service
Date: Thu, 26 Dec 2024 15:35:10 +0000
Message-ID: <316538.c2562892742@nixpkgs.nixlore.dev>
In-Reply-To: <316538@nixpkgs.nixlore.dev>
References: <316538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316538#issuecomment-2562892742
X-GitHub-Login: yashas3013
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same error running asusctl, but there is no version mismatch

```
thread 'main' panicked at asusctl/src/main.rs:61:54:
called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.UnknownInterface"), Some("Unknown interface 'org.asuslinux.Platform'"), Msg { type: Error, serial: 1222, sender: UniqueName(":1.15"), reply-serial: 5, body: Signature("s"), fds: [] })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Aborted (core dumped)
```

systemctl status asusd
```
● asusd.service - ASUS Notebook Control
     Loaded: loaded (/etc/systemd/system/asusd.service; linked; preset: enabled)
     Active: active (running) since Thu 2024-12-26 20:37:31 IST; 12min ago
    Process: 1136 ExecStartPre=/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5/bin/sleep 1 (code=exited, status=0/SUCCESS)
   Main PID: 1392 (asusd)
         IP: 0B in, 0B out
         IO: 9.1M read, 16.0K written
      Tasks: 22 (limit: 18306)
     Memory: 12.8M (peak: 16.6M)
        CPU: 389ms
     CGroup: /system.slice/asusd.service
             └─1392 /nix/store/j9xl40s15q7lhx1kv8yd2f77b9j20046-asusctl-6.0.9/bin/asusd

Dec 26 20:37:31 nixos asusd[1392]: [WARN  rog_aura::aura_detection] the aura_support.ron file has no entry for this model: GA403UV, 19b6
Dec 26 20:37:31 nixos asusd[1392]: [WARN  rog_aura::aura_detection] the aura_support.ron file has no entry for this model: GA403UV, 19b6
Dec 26 20:37:31 nixos asusd[1392]: [WARN  rog_aura::aura_detection] the aura_support.ron file has no entry for this model: GA403UV, 19b6
Dec 26 20:37:31 nixos asusd[1392]: [WARN  rog_aura::aura_detection] the aura_support.ron file has no entry for this model: GA403UV, 19b6
Dec 26 20:37:31 nixos asusd[1392]: [INFO  rog_aura::aura_detection] Matched to GA403U
Dec 26 20:37:31 nixos asusd[1392]: [INFO  config_traits] Parsed RON for "asusd::ctrl_aura::config::AuraConfig"
Dec 26 20:37:31 nixos asusd[1392]: [INFO  dmi_id] Found dmi ID info at "id"
Dec 26 20:37:31 nixos asusd[1392]: [WARN  asusd::ctrl_aura::controller] No asus::kbd_backlight found for ROG Zephyrus G14 ??
Dec 26 20:37:31 nixos asusd[1392]: [INFO  asusd::ctrl_aura::controller] Found 1 Aura devices
Dec 26 20:37:31 nixos systemd[1]: Started ASUS Notebook Control.
```

version of asusctl and asusd
```
$ ls -l $(which asusctl)
lrwxrwxrwx 1 root root 69 Jan  1  1970 /run/current-system/sw/bin/asusctl -> /nix/store/j9xl40s15q7lhx1kv8yd2f77b9j20046-asusctl-6.0.9/bin/asusctl
```

```
[yas@nixos:~]$ ls -l $(which asusd)
lrwxrwxrwx 1 root root 67 Jan  1  1970 /run/current-system/sw/bin/asusd -> /nix/store/j9xl40s15q7lhx1kv8yd2f77b9j20046-asusctl-6.0.9/bin/asusd
```

I added asusctl by following this (link)[https://asus-linux.org/guides/nixos/]

I tried it 24.11 version NixOS, I am getting the same error which uses 6.0.12 asusctl 
nix-info output:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.984.0b8e7a1ae5a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Is there anything that I am missing here?
