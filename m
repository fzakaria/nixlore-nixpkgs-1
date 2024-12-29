From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib: (re-)export all `builtins` functions
Date: Sun, 29 Dec 2024 19:18:09 +0000
Message-ID: <369215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369215
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember couple months ago in The Nix Hour #76 ([specifically around this timestamp](https://youtu.be/G_KGcVjaS5c?t=241)), @infinisil mentioned ideally nixpkgs should export all builtin symbols, and I very very strongly agree with this.

Could we possibly expose all symbols by doing something like this (not exactly like this, but internally somewhere in `lib/default.nix`):

```nix
lib = with lib; extend (_: _: (removeAttrs builtins (intersectLists (attrNames lib) (attrNames builtins))))
```

This way, functions only exist in `builtins` can be re-exported, while not replacing functions with different implementations in `nixpkgs.lib` (like `functionArgs`), and potentially, new `nixpkgs.lib` functions.

Also there's the question whether this proposal is in conflict with [this TODO](https://github.com/NixOS/nixpkgs/blob/082903a098e64f44e26fe12d75c1e34073e4456d/lib/default.nix#L70).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369215
