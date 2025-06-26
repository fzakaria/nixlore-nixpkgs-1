From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcr-ssh-agent: SSH_AUTH_SOCK not set and service not started automatically
Date: Thu, 26 Jun 2025 10:46:12 +0000
Message-ID: <420193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420193
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Disclaimer: I am (very) new to NixOS.

I am in the process of migrating my previous Arch install to Nix and am currently trying to set up gcr as my SSH-Agent under/with Hyprland.

I have set
```
services.gnome.gnome-keyring.enable = true;
```
in my NixOS config and 
```
services.gnome-keyring.enable = true;
```
in my home-manager config.

My (login) keyring gets opened on login as expected, and I can view all my secrets in seahorse.

gcr-ssh-agent seems to be enabled
```
[user@laptop:~/nix-template]$ nix eval .#nixosConfigurations.laptop.config.services.gnome.gcr-ssh-agent.enable
true
```
and the systemd user service is present. 

However the service not started by default/when I log in and also $SSH_AUTH_SOCK does not get set.
Based on 
> An option has been added, under services.gnome.gcr-ssh-agent.enable, which effectively sets up systemd services and SSH_AUTH_SOCK

from #379731, I would expect the service to auto-start and $SSH_AUTH_SOCK to be set.

Perhaps my assumptions about $SSH_AUTH_SOCK being set and `gcr-ssh-agent` beeing auto-started are wrog - if so feel free to correct me (and ideally tell me how to configure the service to start and how to ensure $SSH_AUTH_SOCK gets set)

### Steps to reproduce

1. Add/Enable gnome-keyring to system and via home-manager as described above. 
2. `systemctl status --user gcr-ssh-agent.service` after login (shows not started)
3. `env | grep SSH_AUTH_SOCK` produces no output (SSH_AUTH_SOCK not set)

### Expected behaviour

I'd expect $SSH_AUTH_SOCK to be set, and the gcr-ssh-agent to start automatically

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19 

also mentioning @nezia1 because of the PR that added the gcr-ssh-agent options.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420193
