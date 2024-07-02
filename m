From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xpra has hardcoded broken path /usr/bin/xdg-open for open command on NixOS
Date: Tue, 02 Jul 2024 23:00:30 +0000
Message-ID: <324175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324175
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Xpra supports forwarding `xdg-open` invocations from the server to the client. The Xpra client defaults to hardcoding `/usr/bin/xdg-open` as the command to invoke on the client, which does not exist in NixOS.

This bug does not impact hosts other than NixOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#xpra -- attach ...`
2. Invoke `xdg-open` somehow.

### Expected behavior
The Xpra client should invoke the local `xdg-open`.

### Screenshots
N/A.

### Additional context
This could be fixed by setting the open command to just `xdg-open`, but it might match the intent better to change it to something like `${pkgs.xdg-utils}/bin/xdg-open` perhaps. Presumably, the point of doing it this way is to avoid any other copies of `xdg-open` that might appear on the `$PATH`, e.g. Xpra's own. I suppose we can't really rely on `/run/current-system/sw` to exist: even if we could on NixOS, we can't on other Linux distributions running Nix, where `/usr/bin/xdg-open` might make more sense. It seems to me that the best compromise, then, is to hardcode a path to `xdg-utils` copy of `xdg-open` and users can override this using the `--open-command` option if needed.

The open command that Xpra uses is configurable on the client-side, but the default is set as a platform-specific variable. On Linux, it is set in [`xpra/platform/posix/features.py`](https://github.com/Xpra-org/xpra/blob/dea16aead5be5276e4976f3a1fa4766a3c852d8e/xpra/platform/posix/features.py#L48). Because there are separate values for both Windows and Darwin hosts, patching the value to `xdg-utils` shouldn't ever break them (but of course it should still be a Linux-specific patch, otherwise it unnecessarily brings `xdg-utils` into the closure.)

### Notify maintainers

@offlinehacker @numinit @mvnetbiz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2, NixOS, 24.11 (Vicuna), 24.11.20240627.b2852eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - channels(john): `""`
 - nixpkgs: `/nix/store/qgbn0imyridkb9527v6gnv6z3jzzprb9-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324175
