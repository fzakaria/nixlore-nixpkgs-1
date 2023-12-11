From: "macaquinyho" <macaquinyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot unset a variable in environment.sessionVariables
Date: Mon, 11 Dec 2023 09:03:04 +0000
Message-ID: <273502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273502
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In NixOS, it is impossible to  undefine an already defined variable with environment.sessionVariables

### Steps To Reproduce
Steps to reproduce the behavior:
1. Define a variable in the config (In this case, NIXOS_OZONE_WL) with environment.sessionVariables
2. Rebuild the system and reboot or logout
3. Login to load the variables defined by the login process
4. Undefine a variable in the config (In this case, NIXOS_OZONE_WL) commenting out the environment.sessionVariables statement
5. Rebuild the system and reboot or logout
6. Login to load the variables defined by the login process
7. Check that NIXOS_OZONE_WL is still set (to "0" ???), even through it has been removed 

### Expected behavior
If the module is reproducible, it should just unset the variable and forget it exists anymore.

### Screenshots


### Additional context
Tested on 23.11, and this makes it impossible to disable wayland on VSCode, because NIXOS_OZONE_WL is checked for being set or unset, and not for its value (1 or 0 or whatever).

### Notify maintainers
@figsoda 
I coudn't find a mantainer, sorry for the mention if it is unappropiate


### Metadata


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 23.11 (Tapir), 23.11.20231207.b4372c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273502
