From: "bunny351" <bunny351@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CHICKEN Scheme is incorrectly configured as cross-compiled environment
Date: Thu, 21 Dec 2023 21:32:22 +0000
Message-ID: <275901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275901
X-GitHub-Login: bunny351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The currently available package for the CHICKEN Scheme compiler and
runtime system (http://www.call-cc.org) is incorrectly configured and
requires extra steps by the user to build extensions ("eggs").

CHICKEN itself supports cross-compilation but also can be built in
a special mode ("cross chicken") that allows compiling Scheme code
for separate host- and target-systems. This is only intended for 
particular situations, e.g. when building cross compilers for embedded
systems, and should not be the mode configured for users that intend
to compile programs solely for a specific platform.

### Steps To Reproduce

Whether CHICKEN is built as a "cross chicken" can be easily seen
by evaluating `csi -p '##sys#features'` or by just starting `csi`: you will
see a `#:cross-chicken` in the output of the former command or `cross`
in the feature list in the banner for the latter.

When users now compile an extension ("egg") package, things will
work unless installation paths are overridden via environment variables,
a use case particularly important with Nix, as we can not install extensions
in the system paths. Here the `-host` option needs to be passed to
make the environment variable `CHICKEN_INSTALL_REPOSITORY` work.

I haven't done further experiments but this configuration is most certainly
not what a user expects unless he or she intends to have a Scheme system
capable of compiling executables for two different environments at the same
time, so there may be other problems with this setup.

### Expected behavior

I'm aware of the fact that all standard extensions for CHICKEN are available
as Nix packages, but since users need to test and run extensions written
by themselves and since extensions are also used as a distribution mechanism
for library code, not being able to override the installation paths will make it
impossible to use `chicken-install` unless the `-host` option is passed.

The "cross chicken" mode is selected during configuration before building
CHICKEN when `TARGET_C_COMPILER` does not equal `C_COMPILER`
(see line 121 in defaults.make). I'm not enough of a Nix expert to fathom out
the magic of the derivation for the CHICKEN package, so I suggest to 
ensure that the value of these two variables is identical to avoid the "cross"
configuration.

### Metadata

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 23.11 (Tapir), 23.11.2004.1e2e384c5b7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - channels(bunny351): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275901
