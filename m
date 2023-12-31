From: "amsam0" <amsam0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb: unable to debug executable on macOS
Date: Sun, 31 Dec 2023 19:18:22 +0000
Message-ID: <277958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277958
X-GitHub-Login: amsam0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On macOS, lldb fails to debug an executable with the error `shell expansion failed (reason: could not get support executable directory for lldb-argdumper tool). consider launching with 'process launch'.`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p lldb`
2. `lldb <some executable>`
3. Enter `run` command
4. Observe error: `shell expansion failed (reason: could not get support executable directory for lldb-argdumper tool). consider launching with 'process launch'.`

### Expected behavior

lldb to successfully run and debug the executable.

### Additional context

[This StackOverflow answer](https://stackoverflow.com/a/58806739) suggested using `process launch -X 0 --` instead of `run`. This does not work, but gives another error: `unable to locate debugserver`. Might be an indication of another issue with lldb on macOS.

Xcode's lldb works perfectly fine.

### Notify maintainers

@dtzWill @Ericson2314 @lovek323 @alyssais @RaitoBezarius @rrbutani @sternenseemann

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277958
