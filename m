From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdc does not include gdmd
Date: Sat, 06 Jul 2024 04:59:47 +0000
Message-ID: <324961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324961
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `gdc` package does not include the `gdmd` wrapper script, needed for compatibility with the DMD compiler.

### Steps To Reproduce
```
$ nix build nixpkgs#gdc
$ ls result/bin/gdc
result/bin/gdc
$ ls result/bin/gdmd
ls: cannot access 'result/bin/gdmd': No such file or directory
```

### Expected behavior
`gdmd` should be part of the `gdc` package.

### Additional context
`gdmd` allows GDC to bootstrap the DMD compiler.

### Notify maintainers
@Ericson2314 @Synthetica9 @vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.11-300.fc40.x86_64, Fedora Linux, 40 (Sway), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324961
