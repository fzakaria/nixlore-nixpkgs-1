From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eww 0.6.0 string truncation problems?
Date: Thu, 02 May 2024 08:41:23 +0000
Message-ID: <308473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308473
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to eww 0.6.0 from unstable I've got problems showing some strings in some of my widgets, one that shows the hour and another the minutes using two digits each one, i.e. : "09 : 10".

When using eww 0.6.0 the string shown is like this: "... : ..."

In eww's github repo I can see that there is a commit after version 0.6.0:

https://github.com/elkowar/eww/commit/2c8811512460ce6cc75e021d8d081813647699dc

And cloning eww repo with that commit, compiling it and using a local eww executable the problem explained before disappears for me.

There's also another problem, asking eww-0.6.0 for version number shows it's @version 0.5.0:

```console
[user@system:~]$  /nix/store/ws61aiclafaga48kb59bgpmh08q6ya5p-eww-0.6.0/bin/eww --version
eww 0.5.0
```

### Steps To Reproduce
1. install unstable eww 0.6.0
2. Use some string truncation (I think this is the problem)
3. I see "..." where a two char string with the hour should appear.

### Expected behavior
eww should work as expected.

### Additional context
Cloning eww repo with latest commit after v0.6.0 was published solves the problem for me.

### Metadata 
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.8.8, NixOS, 23.11 (Tapir), 23.11.6759.0638fe2715d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixos-23.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308473
