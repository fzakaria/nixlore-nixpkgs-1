From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open WebUI: Web Search use Google PSE causes core dump
Date: Mon, 08 Jul 2024 23:50:46 +0000
Message-ID: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using Open WebUI via NixOS, I configured Google PSE and tries to search something, but It core dumped after some seconds, from the journalctl output it seems the search result is received, but something went wrong when processing the search result. (Not sure I provided the correct Google PSE Engine ID, but I can not find a more possible correct one).

I have already reported this issue to [upstream](https://github.com/open-webui/open-webui/discussions/3721), but this might be a nixos specific issue since there is [another related issue](https://github.com/open-webui/open-webui/discussions/3594) which is also using nixos, and other users which is not using nixos have not report similar issue yet.

### Steps To Reproduce

see the [issue from upstream](https://github.com/open-webui/open-webui/discussions/3721#:~:text=not%20valid%20JSON-,Steps%20to%20Reproduce,-%3A)

### Expected behavior

No error occurs

### Screenshots

see the [issue from upstream](https://github.com/open-webui/open-webui/discussions/3721#:~:text=Logs%20and%20Screenshots)

### Additional context

Some fact worth to be noticed:

1. Using Google PSE (see [this issue](https://github.com/open-webui/open-webui/discussions/3721)) and SearXNG (see [another related issue](https://github.com/open-webui/open-webui/discussions/3594)) can both cause core dump
2. Only nixos user reported similar issue until now
3. It works well when "Web Search" is not enabled.
4. The web search result is received and printed into journal before core dump, seems it's some post processing of the search result cause core dump.

### Notify maintainers

@shivaraj-bh @drupol

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.6.32, NixOS, 24.11 (Vicuna), 24.11.20240701.00d80d1`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.4`
- nixpkgs: `/nix/store/j4jzjbr302cw5bl0n3pch5j9bh5qwmaj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325673
