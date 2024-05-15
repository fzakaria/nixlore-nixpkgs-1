From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octaveFull's XDG desktop shortcut doesnt point to octave-env binary
Date: Wed, 15 May 2024 12:08:57 +0000
Message-ID: <311926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311926
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When defining ``octaveFull`` inside of ``environment.systemPackages`` the desktop shortcut that gets installed globally doesn't point to the correct executable. The executable that it points to is the one of the non-wrapped package, causing any plugins that are installed to fail to load.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put the following in ``configuration.nix``
```nix
   environment.systemPackages = with pkgs; [
      (octaveFull.withPackages (ps: with ps; [
         # octavePackages in search.nixos.org
         signal
      ]))
   ];
```
2. Do a ``nixos-rebuild switch``
4. Try launching the application from your desktop menu/launcher
5. Open the command pallete inside of the program
6. Type in ``pkg load signal`` - THIS fails

HOWEVER, if we launch octave from the commandline instead by issuing the ``octave --gui`` command, everything works as it should.

### Expected behavior
When you launch octaveFull from the desktop menu it should behave the same as if it was launched from the commandline.

### Screenshots
When launched from the OS desktop menu.

![image](https://github.com/NixOS/nixpkgs/assets/4696350/5f832e15-34f9-4c52-8722-7c2b7e9aae75)

When launched from the command-line
![image](https://github.com/NixOS/nixpkgs/assets/4696350/03a01acd-1b36-4639-b520-43b03578ac07)

### Additional context
Inside of your octave-env derivation that's generated when you do a system rebuild, theres a file located ``share/applications/org.octave.Octave.desktop``, there you'd be able to see that the wrong executable path is used for it. Please fix this.

### Notify maintainers

@doronbehar
@r-ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-zen1, NixOS, 23.11 (Tapir), 23.11.20240504.651b470`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(nikp123): `""`
 - nixpkgs: `/etc/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311926
