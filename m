From: "jwfang" <jwfang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mosh login with fish as login shell, home-manager.sessionVariables overwritten by system environment with the same name
Date: Wed, 10 Apr 2024 08:00:13 +0000
Message-ID: <303048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303048
X-GitHub-Login: jwfang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. NixOS configuration: 
    `server`: mosh.enable, fish.enable, user.XXX.shell = pkgs.fish
     `client`: mosh.enable
2. home-manager configuration, create a sessionVariable which has also system default: 
  such as `home.sessionVariables.PAGER = "most"`
3. `ssh` to HOST 
   echo $PAGER                  # show _most_ 
5. `mosh` to HOST
  echo $PAGER                   # show _less_, system default
### Expected behavior
`ssh` and `mosh` show the same result as in home-manager configuration

### Additional context
I tried manually run `ssh HOST mosh-server` to started the server, then inspect enivronment variables
of the waiting server process. It has the following relevant environments:
```
__fish_nixos_env_preinit_sourced=1
__HM_SESS_VARS_SOURCED=1
PAGER=most
```
but **NO** `__NIXOS_SET_ENVIRONMENT_DONE`.

That's very wierd, i don't know why `__NIXOS_SET_ENVIRONMENT_DONE` disappear. I guess
the missing `__NIXOS_SET_ENVIRONMENT_DONE` cause `set-environment` re-sourced and overwrote the already settled `PAGER` again when `mosh-server` exec into `fish`.

### Notify maintainers
@marsam 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5742.219951b495fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303048
