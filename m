From: "vegaelle" <vegaelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package webfontkitgenerator lacks dependency brotli
Date: Thu, 08 Aug 2024 08:23:26 +0000
Message-ID: <333184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333184
X-GitHub-Login: vegaelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using Webfontkitgenerator from nixpkgs, trying to generate a CSS file for a font hangs, with stderr showing an `ImportError: no module named brotli`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run webfontkitgenerator, for example with `nix run "nixpkgs#webfontkitgenerator"`
2. Select any TTF file, select an output directory, and click "Generate"
3. The program hangs at 0%, with the error in the stderr

### Expected behavior
The font should generate without errors.

### Additional context
I’ve successfully managed to use this program on nixos in the past, by crafting a shell with the missing dependency (i lost the shell info, unfortunately)

### Notify maintainers

@BenediktBroich 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.20240721.63d37cc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/lzhqf5y9dcgfkg5f7f96jjc814pgrsqy-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333184
