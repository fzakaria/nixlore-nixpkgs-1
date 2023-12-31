From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: theHarvester missing ujson dependency
Date: Sun, 31 Dec 2023 02:46:57 +0000
Message-ID: <277829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277829
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After build, whent running the application, it complains about a ModuleNotFoundError, ujson module.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install [theHarvester](https://search.nixos.org/packages?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=theharvester) application
2. run the application

### Expected behavior
The application, runs and initializes with no problems.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/104371494/a444f603-99c8-4588-a6dd-f14428194591)

### Additional context
it happend on stable and unstable with the samoe output (didn't test on the deprecated)

I took a look at the nix build file, and indeed the dependency is missing, i assume it would be a simple fix, just by adding it, however I don't feel confident on submitting a pr for that...

### Notify maintainers
@c0bw3b
@fabaff
@treemo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20231225.d02d818`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/277829
