From: "m0tholith" <m0tholith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RetroArch dynamically linked library error
Date: Tue, 25 Jun 2024 15:48:56 +0000
Message-ID: <322442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322442
X-GitHub-Login: m0tholith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing RetroArch and running `retroarch`, I get the error:
```console
Could not start dynamically linked executable: retroarch
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `retroarch` to `environment.systemPackages`
2. Run `nixos-rebuild switch`
3. Run `retroarch`

### Expected behavior
RetroArch would run without problems.

### Additional context
The [wiki page for RetroArch](https://nixos.wiki/wiki/RetroArch) doesn't mention this error at all. I couldn't find any other people having this problem either (at least nobody in the issue tracker in GitHub).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6, NixOS, 24.11 (Vicuna), 24.11pre642660.a71e967ef369`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322442
