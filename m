From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: git rev parsing for .version-suffix prints unwanted errors
Date: Sat, 14 Dec 2024 17:37:01 +0000
Message-ID: <365222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365222
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
In the legacy version nixos-rebuild there is a block of code dedicated to writing the current git rev of nixpkgs into the `.version-suffix` file of the source directory. ng took that part of the code into ng but missed the check for the `.git` directory: https://github.com/NixOS/nixpkgs/blob/e61a2da3885cf5846476b643152cedc86516d802/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L580

That makes systems that are based on non-git nixpkgs (eg. nix-store based nixpkgs) print some unwanted errors, eg.:
```
$ nixos-rebuild-ng switch -v
debug: nixos_rebuild.process: calling run with args=['nix-instantiate', '--find-file', 'nixpkgs', '-v'], kwargs={'stdout': -1}, extra_env=None
evaluating file '<nix/derivation-internal.nix>'
copying '/nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source'...
debug: nixos_rebuild.process: captured output stdout='/nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source\n', stderr=None
debug: nixos_rebuild.process: calling run with args=['git', '-C', PosixPath('/nix/store/5wvrlpfrwlmg24ywkybvidyzcvki6bwx-source'), 'rev-parse', '--short', 'HEAD'], kwargs={'stdout': -1}, extra_env=None
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
```
---
The problem should probably be addressed in another discussion, but IMHO, the whole concept of having some tools writting the revision of the nixpkgs git directory is not really the good way to solve the problem here.
It would never work for people (like me) that do not build from channels or a mutable nixpkgs with a .git.

I do not have a better solution to propose, though.
Would it even be better to get rid of the whole thing and stop writting "impurely" the git rev into `.version-suffix` anywhere if there is no complete solution for this problem this way?

Here are some of the tools that do that (I trimmed the output):
```
$ grep -rni '.version-suffix'
pkgs/top-level/make-tarball.nix:32:    echo -n $VERSION_SUFFIX > .version-suffix
pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh:621:            echo -n "$suffix" > "$nixpkgs/.version-suffix" || true
pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py:323:            (nixpkgs_path / ".version-suffix").write_text(rev)
nixos/modules/installer/cd-dvd/channel.nix:36:        echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
nixos/lib/make-multi-disk-zfs-image.nix:118:      echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
nixos/lib/make-channel.nix:25:    echo -n $VERSION_SUFFIX > .version-suffix
nixos/lib/make-disk-image.nix:317:    echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
nixos/lib/make-single-disk-zfs-image.nix:106:      echo -n ${config.system.nixos.versionSuffix} > $out/nixos/.version-suffix
```
## Notify maintainers

@thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365222
