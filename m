From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.meilisearch` doesn't respect `system.stateVersion`
Date: Wed, 17 Jul 2024 17:31:19 +0000
Message-ID: <327978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327978
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

- Meilisearch fails to start after https://github.com/NixOS/nixpkgs/pull/325354 was merged.
  It gives me the following error upon a rebuild

      Error: Your database version (1.8.3) is incompatible with your current engine version (1.9.0).
      To migrate data between Meilisearch versions, please follow our guide on https://www.meilisearch.com/docs/learn/update_and_migration/updating.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Set `services.meilisearch.enable = true` one week ago, e.g. prior to https://github.com/NixOS/nixpkgs/pull/325354 being merged, and populate its database. This uses `meilisearch-1.8.3`
2. Switch to an up-to-date `nixos-unstable`, This uses `meilisearch-1.9.0`
3. Rebuild your system.
4. Observe that Meilisearch fails to start.

### Expected behavior
A clear and concise description of what you expected to happen.

- I expect it to either use an old version of the `meilisearch` package, according to [`system.stateVersion`](https://search.nixos.org/options?show=system.stateVersion) such that the database is still compatible, or to otherwise migrate it automatically such that there is no issue (similar to [what i do with my own sharkey package](https://github.com/sodiboo/nix-config/blob/5704cabee1d81c461994b44c4b9673abd3296863/sharkey/module.nix#L190C50-L190C65))

### Screenshots
If applicable, add screenshots to help explain your problem.

![An screenshot of the activation output, showing that it's stopping meilisearch.service, doing various other things, then starting meilisearch.service. Starting it fails for the reason given above.](https://github.com/user-attachments/assets/94f21512-8308-4e6e-bf98-289a62171a82)

### Additional context
Add any other context about the problem here.

- I maintain a private sharkey instance. As part of this, [i use the `services.meilisearch` module](https://github.com/sodiboo/nix-config/blob/5704cabee1d81c461994b44c4b9673abd3296863/sharkey/module.nix#L226-L231). It doesn't do much fancy. I've simply enabled meilisearch, and it complained after a recent system update.
- My system has had [`system.stateVersion = "23.11";`](https://github.com/sodiboo/nix-config/blob/5704cabee1d81c461994b44c4b9673abd3296863/nix.mod.nix#L19) since far before i ever touched the Meilisearch module

### Notify maintainers

@Br1ght0ne and @happysalada are [the maintainers for the meilisearch module](https://github.com/NixOS/nixpkgs/blob/35a24e21b5d0fc7aa528f061ffdc68b16d45d596/nixos/modules/services/search/meilisearch.nix#L11).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
oxygen ~ $ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.11 (Vicuna), 24.11.20240714.693bc46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/iqxdbcjlg9wx8gdc8bdhy9nsd5imcbjp-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327978
