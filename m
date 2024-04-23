From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Forgejo module changes openssh settings even when using built in ssh server
Date: Tue, 23 Apr 2024 07:59:54 +0000
Message-ID: <306205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306205
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The option to enable the built in ssh server is `services.forgejo.settings.server.START_SSH_SERVER`, however the module checks for `services.forgejo.settings.START_SSH_SERVER`

Here's the line that does the check:
https://github.com/NixOS/nixpkgs/blob/6143fc5eeb9c4f00163267708e26191d1e918932/nixos/modules/services/misc/forgejo.nix#L631

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable forgejo and set `services.forgejo.settings.server.START_SSH_SERVER` to true
2. Set `services.openssh.settings.AcceptEnv` to anything

### Expected behavior
There's no conflicting definition, and my system config builds just fine

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/39011842/bb32c0a3-e49a-4c1b-ad60-763ef722dffb)

### Notify maintainers

@emilylange @bendlas

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.86, NixOS, 23.11 (Tapir), 23.11.20240422.ea97158`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/g861759ghxxwvyfdbv17xf3iahgm8rcb-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306205
