From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitnuro: missing libGL at runtime
Date: Mon, 08 Apr 2024 11:44:19 +0000
Message-ID: <302550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302550
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gitnuro crashes immediately with a missing libGL error at runtime.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#gitnuro`

```
After reading prefs, got 3 tabs
TabViewModel - Trying to open repository /home/phillip/Dokumente/Git/KeyToXml
TabViewModel - Trying to open repository /home/phillip/Dokumente/Git/compix
TabViewModel - Trying to open repository /home/phillip/Dokumente/Git/NixOps
SLF4J: Failed to load class "org.slf4j.impl.StaticLoggerBinder".
SLF4J: Defaulting to no-operation (NOP) logger implementation
SLF4J: See http://www.slf4j.org/codes.html#StaticLoggerBinder for further details.
Exception in thread "main" java.lang.UnsatisfiedLinkError: /home/phillip/.skiko/f45c402aa4e9af92056695052a7d660cade0c952f4f82227886405caa27ebdf4/libskiko-linux-x64.so: libGL.so.1: cannot open shared object file: No such file or directory
```
(and a long java trace to follow)

### Expected behavior
LibGL should be found and gitnuro should not crash

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Still works in NixOS 23.05

### Notify maintainers
@zendo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.20240311.ddcd759`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(phillip): `"nixpkgs"`
 - nixpkgs: `/home/phillip/.nix-defexpr/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302550
