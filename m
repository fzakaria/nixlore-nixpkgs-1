From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3: _decimal extension module gets removed on darwin
Date: Wed, 06 Nov 2024 21:26:29 +0000
Message-ID: <354088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354088
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Looking in the logs of a darwin build of `python312` (or any other version) will show that the `_decimal` module gets built.
However the logic that checks if the module can be imported doesn't seem to work correctly with our build environment, so it removes it after building.
We already have `mpdecimal` in `buildInputs`, but it doesn't seem to find it in this case.
(the `tkinter` related logs are expected, ignore them)
```
[ERROR] _decimal failed to import: dlopen(/private/tmp/nix-build-python3-3.12.4.drv-0/Python-3.12.4/build/lib.macosx-10.12-x86_64-3.12/_decimal.cpython-312-darwin.so, 0x0002): Library not loaded: @rpath/libmpdec.4.dylib
  Referenced from: <A7DAC620-42ED-3CE3-9945-DF6477190F69> /private/tmp/nix-build-python3-3.12.4.drv-0/Python-3.12.4/Modules/_decimal.cpython-312-darwin.so
  Reason: tried: '/private/tmp/nix-build-python3-3.12.4.drv-0/Python-3.12.4/libmpdec.4.dylib' (no such file), '/usr/local/lib/libmpdec.4.dylib' (no such file), '/usr/lib/libmpdec.4.dylib' (no such file, not in dyld cache)
The necessary bits to build these optional modules were not found:
_tkinter                                                       
To find the necessary bits, look in configure.ac and config.log.
 
Following modules built successfully but were removed because they could not be imported:
_decimal    
```
### Expected behavior
`_decimal` doesn't get removed

### Notify maintainers
@natsukium
@mweinelt

Darwin: @NixOS/darwin-maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241027.0fcb98a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/93haqkb7bl8l90vpfqgkygrd5l13gafm-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354088
