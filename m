From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python-matter-server: include server extra
Date: Sat, 21 Oct 2023 11:39:41 +0000
Message-ID: <262521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262521
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
cc #255774

- Fixes PEP420 namespacing issue in the `home-assistant-chip-core` package.
- Includes the `server` extra on the `python-matter-server` top-level attribute
- Improves import coverage, to show working imports

<del>That got everything a bit closer to something working, but I'm still seeing the following problem:</del>
<pre>
❯ ./result/bin/matter-server
Traceback (most recent call last):
  File "/nix/store/g69q2dd43bprq1cm00p9wiksfgi9cqry-python3.10-python-matter-server-3.7.0/bin/.matter-server-wrapped", line 6, in <module>
    from matter_server.server.__main__ import main
  File "/nix/store/g69q2dd43bprq1cm00p9wiksfgi9cqry-python3.10-python-matter-server-3.7.0/lib/python3.10/site-packages/matter_server/server/__init__.py", line 3, in <module>
    from .server import MatterServer
  File "/nix/store/g69q2dd43bprq1cm00p9wiksfgi9cqry-python3.10-python-matter-server-3.7.0/lib/python3.10/site-packages/matter_server/server/server.py", line 13, in <module>
    from ..common.helpers.api import APICommandHandler, api_command
  File "/nix/store/g69q2dd43bprq1cm00p9wiksfgi9cqry-python3.10-python-matter-server-3.7.0/lib/python3.10/site-packages/matter_server/common/helpers/api.py", line 8, in <module>
    from matter_server.common.helpers.util import parse_value
  File "/nix/store/g69q2dd43bprq1cm00p9wiksfgi9cqry-python3.10-python-matter-server-3.7.0/lib/python3.10/site-packages/matter_server/common/helpers/util.py", line 24, in <module>
    from chip.clusters.ClusterObjects import ClusterAttributeDescriptor
  File "/nix/store/fzxz98r2qyrx37lxml1sb4h5hk1my7l4-python3.10-home-assistant-chip-core-2023.6.0/lib/python3.10/site-packages/chip/clusters/__init__.py", line 25, in <module>
    from . import Attribute, CHIPClusters, Command
  File "/nix/store/fzxz98r2qyrx37lxml1sb4h5hk1my7l4-python3.10-home-assistant-chip-core-2023.6.0/lib/python3.10/site-packages/chip/clusters/Attribute.py", line 39, in <module>
    from .ClusterObjects import Cluster, ClusterAttributeDescriptor, ClusterEvent
ModuleNotFoundError: No module named 'chip.clusters.ClusterObjects'
</pre>

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262521
base-commit: 397a9c1eb4c30d4b9cbe8bab74126be15a5d1ddb
