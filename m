From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use ISO from Archive.org for ut1999 instead of buying GOG release
Date: Mon, 27 Jan 2025 15:29:44 +0000
Message-ID: <366387.c2616073915@nixpkgs.nixlore.dev>
In-Reply-To: <366387@nixpkgs.nixlore.dev>
References: <366387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366387#issuecomment-2616073915
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be happy for some guidance. I did check out the pull request locally, applied these changes and tried building them with `nixpkgs-review wip` I get the error:
```shell
Fehler: Anwendung des Patches fehlgeschlagen: pkgs/by-name/ut/ut1999/package.nix:38
Fehler: pkgs/by-name/ut/ut1999/package.nix: Patch konnte nicht angewendet werden
Failed to apply diff in /Users/dwt/.cache/nixpkgs-review/rev-24b50ecbc52d41be591d00ab082a2914d4227bde-dirty-3/nixpkgs
$ git worktree remove -f /Users/dwt/.cache/nixpkgs-review/rev-24b50ecbc52d41be591d00ab082a2914d4227bde-dirty-3/nixpkgs
```
Full output is:
```shell
~/C/P/n/nixpkgs  🌱 pr/366387  1m24s 
❯ nixpkgs-review wip 
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /Users/dwt/.cache/nixpkgs-review/rev-24b50ecbc52d41be591d00ab082a2914d4227bde-dirty-3/nixpkgs e57ede447bea3601fe231895949804cf490bcd0c
Bereite Arbeitsverzeichnis vor (losgelöster HEAD e57ede447bea)
Aktualisiere Dateien: 100% (45822/45822), fertig.
HEAD ist jetzt bei e57ede447bea python311Packages.jax: fix build on Darwin (#376874)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/dwt/.cache/nixpkgs-review/rev-24b50ecbc52d41be591d00ab082a2914d4227bde-dirty-3/nixpkgs nixpkgs-overlays=/var/folders/hc/ss_swh2s7rscgx4402mjxtv00000gn/T/tmpwvgewtuo -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
Applying `nixpkgs` diff...
Fehler: Anwendung des Patches fehlgeschlagen: pkgs/by-name/ut/ut1999/package.nix:38
Fehler: pkgs/by-name/ut/ut1999/package.nix: Patch konnte nicht angewendet werden
Failed to apply diff in /Users/dwt/.cache/nixpkgs-review/rev-24b50ecbc52d41be591d00ab082a2914d4227bde-dirty-3/nixpkgs
$ git worktree remove -f /Users/dwt/.cache/nixpkgs-review/rev-24b50ecbc52d41be591d00ab082a2914d4227bde-dirty-3/nixpkgs
```
I would welcome some advice on what I'm doing wrong here.
