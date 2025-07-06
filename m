From: "jerrygreen" <jerrygreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: no custom "port" option
Date: Sun, 06 Jul 2025 09:50:11 +0000
Message-ID: <422897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422897
X-GitHub-Login: jerrygreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

There's no such option "port":

https://search.nixos.org/options?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=services.nextcloud.port

### Steps to reproduce

Install `nextcloud30` (latest available to me by some reason, but should also be reproducible with version 31):
```nix
  environment.systemPackages = with pkgs; [
    nextcloud30
  ];
```
And use any of these configuration options:
```nix
services.nextcloud.port = 9000; # not working
services.nextcloud.config.port = 9000; # not working
services.nextcloud.settings.port = 9000; # not working
services.nextcloud.phpOptions.port = 9000; # not working
```
### Expected behaviour

Expected a port option.

### Screenshots

https://github.com/user-attachments/assets/3ebf7f7b-145f-4024-a2d6-a19b37a9368e

### Relevant log output
```console

```
### Additional context

Unlike with Nix, it is apparently possible to change port with `snap`:

https://github.com/nextcloud-snap/nextcloud-snap?tab=readme-ov-file#httphttps-port-configuration

### System metadata
```txt
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.05 (Uakari), 24.05.5385.1719f27dd95f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Notify maintainers

---

**Note for maintainers:** @bachp @britter @dotlambda @Ma27 @provokateurin

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422897
