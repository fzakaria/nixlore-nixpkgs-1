From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.slither-analyzer: add pythonImportsCheck and passthru.tests
Date: Sun, 24 Mar 2024 15:30:07 +0000
Message-ID: <294867.c2016845157@nixpkgs.nixlore.dev>
In-Reply-To: <294867@nixpkgs.nixlore.dev>
References: <294867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294867#issuecomment-2016845157
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The impor tests did not detect these regressions:
```
$ ./result/bin/slither --version
Traceback (most recent call last):
  File "/nix/store/f192lm98gx05v1awypjnp834qpckyfy0-python3.11-slither-analyzer-0.10.1/bin/.slither-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/f192lm98gx05v1awypjnp834qpckyfy0-python3.11-slither-analyzer-0.10.1/lib/python3.11/site-packages/slither/__main__.py", line 746, in main
    main_impl(all_detector_classes=detectors, all_printer_classes=printers)
  File "/nix/store/f192lm98gx05v1awypjnp834qpckyfy0-python3.11-slither-analyzer-0.10.1/lib/python3.11/site-packages/slither/__main__.py", line 760, in main_impl
    args = parse_args(all_detector_classes, all_printer_classes)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/f192lm98gx05v1awypjnp834qpckyfy0-python3.11-slither-analyzer-0.10.1/lib/python3.11/site-packages/slither/__main__.py", line 301, in parse_args
    version=require("slither-analyzer")[0].version,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ia0zlw106xb1d3vk9swyh8hgb0jfaycc-python3.11-setuptools-69.1.1/lib/python3.11/site-packages/pkg_resources/__init__.py", line 952, in require
    needed = self.resolve(parse_requirements(requirements))
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ia0zlw106xb1d3vk9swyh8hgb0jfaycc-python3.11-setuptools-69.1.1/lib/python3.11/site-packages/pkg_resources/__init__.py", line 813, in resolve
    dist = self._resolve_dist(
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ia0zlw106xb1d3vk9swyh8hgb0jfaycc-python3.11-setuptools-69.1.1/lib/python3.11/site-packages/pkg_resources/__init__.py", line 859, in _resolve_dist
    raise VersionConflict(dist, req).with_context(dependent_req)
pkg_resources.ContextualVersionConflict: (eth-utils 4.0.0 (/nix/store/rs3rsrymslv2cs85fdyqcxhsj3rp0pl6-python3.11-eth-utils-4.0.0/lib/python3.11/site-packages), Requirement.parse('eth-utils<3,>=2.0.0'), {'rlp', 'eth-rlp', 'eth-keys', 'eth-keyfile'})
```
I am working on a PR right now. I'll keep you updated.
