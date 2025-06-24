From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng tries to use the experimental CLI when it shouldn't
Date: Tue, 24 Jun 2025 14:03:30 +0000
Message-ID: <419576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419576
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the end of running `nixos-rebuild boot --fa
st --build-host root@atuin --target-host root@atuin`, I get:

```
error: experimental Nix feature 'nix-command' is disabled; add '--extra-experimental-features nix-command' to enable it
Command '['nix', 'copy', '--from', 'ssh://root@atuin', '--to', 'ssh://root@atuin', PosixPath('/nix/store/37p04xnrviywrndl907slyxcp2vl30md-nixos-system-atuin-25.11.git.ee490a5f5d58M')]' returned non-zero exit status 1.
```

This should probably use nix-copy-closure, like the old implementation did, so that users aren't forced to enable experimental features.

cc @thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419576
