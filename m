From: "kit-ty-kate" <kit-ty-kate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opam-repository: remove broken/unnecessary patch
Date: Sun, 09 Mar 2025 17:00:43 +0000
Message-ID: <388471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388471
X-GitHub-Login: kit-ty-kate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch breaks the `opam-publish` package on nixpkgs. I'm not sure why it was ever necessary but it breaks the invariants of the library and would've never worked for its intended purpose anyway: `CIdent` is a value indicating a variable, not a constant so it will be replaced with an empty string when the new `/nix/store/wq37ah6ayglskxv1viw204j246miz9mw-curl-8.11.0-bin/bin/curl` value isn't recognized. For this reason `opam-publish` currently fails with:
```
$ opam-publish
[ERROR] Uncaught exception: "": command not found.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388471
base-commit: 20c097e47b01d08899a23f36c696c36ef359ee4d
