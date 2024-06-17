From: "andrewufrank" <andrewufrank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing does not start automatically; issue with preset enabled
Date: Mon, 17 Jun 2024 10:04:18 +0000
Message-ID: <320501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320501
X-GitHub-Login: andrewufrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
added package syncthing and a description of the service:
```
 services.syncthing = {
    enable = true;
    user = "frank";  # gives syncthing@frank
    settings = {
      gui = {
        user = "giorgio";
      };
    };
  };
```
The service is created and started with `preset: enabled`but is `disabld`

### Steps To Reproduce
syncthing after boot is not running; status is
```
[root@neprodi:/home/frank/Desktop]# systemctl status syncthing@frank
○ syncthing@frank.service - Syncthing - Open Source Continuous File Synchronization for frank
     Loaded: loaded (/etc/systemd/system/syncthing@.service; disabled; preset: enabled)
     Active: inactive (dead)
       Docs: man:syncthing(1)
```
it can be started with `systemctl start syncthing@frank`

I cannot set it to enabled with `systemctl enable syncthing@frank`- the error is `read only file-system`

### Expected behavior
I expect that after each reboot, the system is started.

I seem t understand that policies in systemd preset are different for different OS. where can I set the policy declaratively?
(I convert from ansible to nixos and have not found the proper documentation).

It maybe that I should add something like `    Install.WantedBy = ["multi-user.target"]; `
but this seems not to be the correc syntax.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.05 (Uakari), 24.05.1409.cc54fb41d137`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320501
