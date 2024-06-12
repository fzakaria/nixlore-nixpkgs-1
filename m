From: "Chwiggy" <Chwiggy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rPackages.r5r breaks as a nix package
Date: Wed, 12 Jun 2024 08:55:52 +0000
Message-ID: <319277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319277
X-GitHub-Login: Chwiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The R package r5r requires a Java back end, this however isn't packaged with the R package, but r5r tries to dynamically download the r5 jar to the package root when needed. This inevitably fails when the package root is in the nix store.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `rPackages.r5r` within a nix-env or direnv.
(Notably this probably isn't reproducible if you have r5r in `~/R` already)
3. try to run `r5_setup`

### Expected behavior
Expected r5r to run.

### Additional context
I don't know if this is something that can be patched, or if this should just mean that the package should be marked as broken.

As it's build by the generic R builder, I'm not sure a human actually ever touched this rPackage.

### Notify maintainers
As the person who last touched the generic builder @amarshall, but i don't know how much this actually falls in your wheel house.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.11 (Vicuña), 24.11.20240607.051f920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3dr5pyja36lvvrszhzffww1jwyrx6i09-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319277
