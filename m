From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban no longer starting after python 3.12 upgrade (unstable)
Date: Tue, 09 Jul 2024 10:34:28 +0000
Message-ID: <325803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325803
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This morning fail2ban fails to start (unstable)

### Steps To Reproduce
Build system with `services.fail2ban.enable = true;`

### Expected behavior
fail2ban to start

### Screenshots
```
warning: the following units failed: fail2ban.service

× fail2ban.service - Fail2Ban Service
     Loaded: loaded (/etc/systemd/system/fail2ban.service; enabled; preset: enabled)
    Drop-In: /nix/store/mvclw544i35h5rs1nfhzb7a4zm01x3j7-system-units/fail2ban.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Tue 2024-07-09 11:11:36 BST; 30s ago
   Duration: 766ms
       Docs: man:fail2ban(1)
    Process: 31555 ExecStart=/nix/store/7isxvz0z77rcrcjj5h1ahp516s6a7z7d-fail2ban-1.0.2/bin/fail2ban-server -xf start (code=exited, status=255/EXCEPTION)
   Main PID: 31555 (code=exited, status=255/EXCEPTION)
         IP: 0B in, 0B out
        CPU: 562ms

Jul 09 11:11:35 glados systemd[1]: Started Fail2Ban Service.
Jul 09 11:11:35 glados fail2ban-server[31555]: 2024-07-09 11:11:35,971 fail2ban.configreader   [31555]: WARNING 'allowipv6' not defined in 'Definition'. Using default one: 'auto'
Jul 09 11:11:36 glados fail2ban-server[31555]: 2024-07-09 11:11:36,022 fail2ban                [31555]: ERROR   No module named 'asynchat'
Jul 09 11:11:36 glados systemd[1]: fail2ban.service: Main process exited, code=exited, status=255/EXCEPTION
Jul 09 11:11:36 glados systemd[1]: fail2ban.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```

### Additional context
Probably the python 3.12 upgrade since a few other packages have had to be disabled.

### Notify maintainers

@Izorkin I think

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11pre650378.655a58a72a66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

### Thank you!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325803
