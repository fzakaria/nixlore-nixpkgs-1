From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sunshine module does not autostart
Date: Thu, 05 Sep 2024 18:05:47 +0000
Message-ID: <339865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339865
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
sunshine service does not start once enabled

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
{
  services.sunshine = {
    enable = true;
    openFirewall = true;
    #    capSysAdmin = true;
  };
}
```
### Expected behavior
for the service to autostart, I saw the autostart option but I believe thats set to true by default.

### Screenshots
```
nixos-config on  main [!?] 
❯ systemctl --user status sunshine
○ sunshine.service - Self-hosted game stream host for Moonlight
     Loaded: loaded (/etc/systemd/user/sunshine.service; enabled; preset: enabled)
     Active: inactive (dead)

nixos-config on  main [!?] 
❯ journalctl --user -u sunshine
-- No entries --
```
### Notify maintainers
@tarantoj @Scrumplex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nixos-config on  main [!?] 
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.4469.6e99f2a27d60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339865
