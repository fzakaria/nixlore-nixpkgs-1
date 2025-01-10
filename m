From: "suntropez" <suntropez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.virtualenv -> time-machine-2.15 -> "Python 3.9 not supported"
Date: Fri, 10 Jan 2025 19:23:21 +0000
Message-ID: <372729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372729
X-GitHub-Login: suntropez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Within a Nix REPL of 24.11:
```
nix-repl> pkgs.python39Packages.virtualenv

error: time-machine-2.15.0 not supported for interpreter python3.9
```

[This commit](https://github.com/NixOS/nixpkgs/commit/2188725eba1453342f8b9fb631ffa697e301cb96) has this changeset:
```
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
```

However, upon consultation of both [the package in PyPI](https://pypi.org/project/time-machine/) and the [project home](https://github.com/adamchainz/time-machine/blob/main/CHANGELOG.rst) I'm left to believe `2.15` should be fine with `3.8`. The next version drops support for `3.8` but retains for `3.9`.

I can PR the partial revert, however, something tells me there might be more to this :thinking: 

cc @fabaff 

[Someone else](https://discourse.nixos.org/t/once-again-stuck-when-updating-flake/56875) seems to have stumbled on this too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372729
