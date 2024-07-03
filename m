From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When syncthing data dir is set to home dir and `key` or `cert` are set then `.config` is owned by root
Date: Wed, 03 Jul 2024 08:26:21 +0000
Message-ID: <324255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324255
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `services.syncthing.dataDir` is set `/home/someUser` and there is no `.config` dir present in this directory it gets auto created. If there are only some settings set (`services.syncthing.settings`) then the `.config` is owned by the configured user (`services.syncthing.user`), however, if the `key` or `cert` are also set then it's owned by root so the user only has read-only access to its contents. Among other things, this stops home-manager service from putting dotfiles there.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable syncthing service and configure it
```
  services.syncthing = {
    enable = true;
    user = "someUser";
    dataDir = "/home/someUser";
    key = "${pkgs.writeText "key.pem" "some-key"}";
  };
```
2. Start the nixos with clean home dir, e.g., via `nixos-rebuild build-vm`
3. Check that the `.config` dir created in `someUser` home dir is owned by `root` (`ll -a /home/someUser`)

### Expected behavior

The `.config` dir is owned by whoever is specified in `services.syncthing.user`.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240627.b2852eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4p0avw1s3vf27hspgqsrqs37gxk4i83i-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324255
