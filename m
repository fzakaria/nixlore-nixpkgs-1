From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: K3b doesn't find libcdparanoia nor flac encoder, again
Date: Tue, 26 Mar 2024 17:04:54 +0000
Message-ID: <299248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299248
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`kdePackages.k3b` fails to find libcdparanoia and flac at runtime. This is a regression from #38325, and appears to be more or less the same issue, except for Plasma 6.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to rip a CD with K3b

### Expected behavior
It works, and lists Flac as a supported format.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The fix from #38325 should still apply in some form? Manually adding flac to `PATH` and libcdparanoia to `LD_LIBRARY_PATH` works around the problem.

### Notify maintainers
@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel
also @svanderburg (maintainer for Plasma 5 K3b)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[leo60228@desktop:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240323.44d0940`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - channels(leo60228): `""`
 - nixpkgs: `/nix/store/amxd2p02wx78nyaa4bkb0hjvgwhz1dq7-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299248
