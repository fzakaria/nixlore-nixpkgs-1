From: "tarneaux" <tarneaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh-abbr: >=v6.2.0 hangs on `_abbr_init:dependencies`
Date: Sun, 15 Jun 2025 16:02:46 +0000
Message-ID: <417007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417007
X-GitHub-Login: tarneaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary

This is a close copy of https://github.com/olets/zsh-abbr/issues/176.

On NixOS 25.05, zsh-abbr >=v6.2.0 hangs for ~30s on most startups, on the step _abbr_init:dependencies.

### Reproducing

Probably just run zsh with home-manager's zsh-abbr enabled ?

Otherwise the easiest method would be to use my home-manager configs from https://github.com/tarneaux/nix in a nixos docker container using `home-manager switch --flake .#tarneo@framy`.

### Debug information

Running `ABBR_DEBUG=1 zsh` shows the hang occuring on `_abbr_init:dependencies`.

Aborting this step reliably makes the next startup hang on this step again.

- `$ABBR_USER_ABBREVIATIONS_FILE`: `/home/tarneo/.config/zsh-abbr/user-abbreviations`
- `$ABBR_TMPDIR` is unset.
- `$XDG_CONFIG_HOME` is unset.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417007
