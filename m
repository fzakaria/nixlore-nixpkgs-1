From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake: populate cmakeFlags but dontUseCmakeConfigure
Date: Sun, 17 Mar 2024 01:18:10 +0000
Message-ID: <296551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296551
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The cmake setup hooks sets many "sane defaults" (install prefixes, build types, toolchains, etc) but it does so in the `configurePhase`. Sometimes, e.g. when building python extensions, one is forced to delegate the running of cmake configuration to another process (e.g. setuptools). In these situations it's common to set `dontUseCmakeConfigure`. However, even then it's often important to still pass extra cmake flags (e.g. via `CMAKE_ARGS` in case of `skbuild`). Currently, it's impossible to reuse the nixpkgs' "defaults" for these occasions because the populating of cmakeFlags is entangled with running cmake.

Note: in case of python extensions we probably also want to guard the setting of installation prefixes, because python build backends may be assuming their own.

Examples of packages affected by this: https://github.com/NixOS/nixpkgs/blob/76de45b55faf23da7cad2a2ca1136da5cd4df95b/pkgs/development/python-modules/mitsuba3/default.nix

Tangentially related: https://github.com/NixOS/nixpkgs/issues/296544

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296551
