From: "caryoscelus" <caryoscelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installing python311Packages.libtorrent-rasterbar doesn't bring libtorrent into scope
Date: Fri, 08 Dec 2023 10:27:18 +0000
Message-ID: <272866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272866
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can install libtorrent-rasterbar python packages (i've tried both 3.10 and 3.11), but they don't expose installed module to python

### Steps To Reproduce
1. `nix-shell -p python311Packages.libtorrent-rasterbar`
2. `python -c 'import libtorrent'`
3. results in `ModuleNotFoundError: No module named 'libtorrent`

### Expected behavior
being able to import libtorrent

### Additional context
the package itself is properly installed and seems to work. if i manually change PYTHONPATH i can import libtorrent, i.e. `PYTHONPATH=/nix/store/l8sm1fw6959dsg2gqrrmqk9wcdcflhqw-libtorrent-rasterbar-2.0.9-python/lib/python3.11/site-packages/ python -c 'import libtorrent'` runs successfully

i have also tried installing via `configuration.nix` with the same results

### Notify maintainers

@peterhoeg
@paveloom

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.1494.b4372c4924d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(caryoscelus): `""`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272866
