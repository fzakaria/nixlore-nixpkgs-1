From: "gustavo-hms" <gustavo-hms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unicode support broken on Kakoune
Date: Fri, 12 Apr 2024 23:12:26 +0000
Message-ID: <303738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303738
X-GitHub-Login: gustavo-hms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Kakoune isn't rendering unicode characters properly. Perhaps a locale issue?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install last Kakoune version ( `2023.08.05`): `nix-env -iA nixpkgs.kakoune`
2. Generate a file with unicode text:
    `echo "Eu sou a chuva que lança a areia do Saara sobre os automóveis de Roma 🚗" > file.txt`
4. Open it with Kakoune: `kak file.txt`
5. You should see that neither `ç`, `ó` or `🚗` are being rendered properly.

### Expected behavior
It was expected that those characters would be displayed without any issue.

If I download the `2023.08.05` release from Kakoune's repo and compile it by hand, those characters are displayed without any issue, so it doesn't seem to be a misconfiguration on my side.

### Screenshots

This is a screenshot of Kakoune from nix:
![image](https://github.com/NixOS/nixpkgs/assets/1659941/eb6ca8eb-b361-4d80-9fab-fcb05343f96c)

This one, on the other hand, is the same `2023.08.05` version but downloaded directly from Kakoune's release page and compiled by hand (by just typing `make`, without nix machinery):

![image](https://github.com/NixOS/nixpkgs/assets/1659941/cf87997f-27b5-4b6f-84eb-b0bb63dc2599)

### Notify maintainers

@vrthra

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.0-27-generic, KDE neon, 6.0, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - nixpkgs: `/home/gustavo/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303738
