From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cuda_sanitizer_api: outputs split improperly
Date: Thu, 17 Oct 2024 23:57:22 +0000
Message-ID: <349426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349426
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Updated description

SomeoneSerge:

- `${cuda_sanitizer_api.bin}/bin/compute-sanitizer` is a broken shell script trying to call `../compute-sanitizer/compute-sanitizer` which was kept in `${cuda_sanitizer_api.out}` instead
- `${cuda_sanitizer_api.out}/compute-sanitize/compute-sanitizer` exists, is an executable with `$ORIGIN` in `DT_RUNPATH`, and appears to work (`-h` prints the help page) when executed directly
- `${cuda_sanitizer_api.out}/compute-sanitizer/` also contains a bunch of `.so`s
- `${cuda_sanitizer_api.out}/compute-sanitizer/include` contains a bunch of `.h`s

CC @NixOS/cuda-maintainers 

## Original description

in `cudaPackages.cudatoolkit` from `cuda-merged-12.4`, `bin/compute-sanitizer` is a short shell script wrapper trying to exec something that is not installed.

Contents of `/nix/store/jgf0bwr4nwgynj0drynsw7z4f9flf84h-cuda_sanitizer_api-12.4.99-bin/bin/compute-sanitizer`:

```bash
#!/bin/sh

DIR="$(dirname -- "$(readlink -f -- "$0")")"
exec "$DIR"/../compute-sanitizer/compute-sanitizer "$@"
```

Executing it results in this error:

```console
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p cudatoolkit --run compute-sanitizer
/nix/store/6y5smq0gvqvwsarlmqnn7x6w40098yg6-cuda-merged-12.4/bin/compute-sanitizer: line 4: /nix/store/jgf0bwr4nwgynj0drynsw7z4f9flf84h-cuda_sanitizer_api-12.4.99-bin/bin/../compute-sanitizer/compute-sanitizer: No such file or directory
```

### Notify maintainers

Team cuda: @ConnorBaker @samuela @SomeoneSerge 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349426
