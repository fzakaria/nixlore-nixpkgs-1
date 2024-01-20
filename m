From: "peter15p" <peter15p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package libmysqlclient fails to install mariadb_config
Date: Sat, 20 Jan 2024 14:52:20 +0000
Message-ID: <282354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282354
X-GitHub-Login: peter15p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running "nix-shell -p libmysqlclient" correctly installs mariadb_config.
When libmysqlclient is installed as a NixOS Configuration, it fails to install mariadb_config.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run the clean NIXOS in VirtualBox nixos-23.11.3019.8bf65f17d807-x86_64-linux.ova
2. Append the following to /etc/nixos/configuration.nix:
environment.systemPackages = with pkgs; [
libmysqlclient
];
3. sudo nixos-rebuild switch
4. reboot
5. type the following in a terminal: mariadb_config
6. Expect mariadb_config to execute.
7. Actually get "The program 'mariadb_config' is not in your PATH."

### Expected behavior
Expect mariadb_config to execute.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
When run in nix-shell, 2 directories are created:
1. /nix/store/48prp9546sqyg3mg6vylb011dxbz05qg-mariadb-connector-c-3.3.5
2. /nix/store/l9dvp5h2x3idbx4nza8hb1r1ds5y620d-mariadb-connector-c-3.3.5-dev

The second directory contains mariadb_config.

BUT when installed as a NixOS package, only the first directory is created.

### Notify maintainers

@Izorkin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 23.11 (Tapir), 23.11.3019.8bf65f17d807`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11.3019.8bf65f17d807"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282354
