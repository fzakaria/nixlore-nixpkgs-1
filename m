From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: espanso (aarch64-darwin)
Date: Fri, 27 Dec 2024 23:26:21 +0000
Message-ID: <368673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368673
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. `nix build github:nixos/nixpkgs/1d7e283f878a8091c1913e136709c7f734a9180f#espanso`

## Build log

https://gist.github.com/n8henrie/db5f5803c882660681f6c527deba7462

tldr:
```
 In file included from /private/tmp/nix-build-espanso-2.2-unstable-2024-05-14.drv-4/source/target/aarch64-apple-darwin/release/build/espanso-modulo-e027c9963c27e2e0/out/wx/src/png/pngerror.c:19:
  /private/tmp/nix-build-espanso-2.2-unstable-2024-05-14.drv-4/source/target/aarch64-apple-darwin/release/build/espanso-modulo-e027c9963c27e2e0/out/wx/src/png/pngpriv.h:536:16: fatal error: 'fp.h' file not found
    536 | #      include <fp.h>
        |                ^~~~~~
```
## Additional context

I don't think we've changed anything in the espanso package recently (only recent changes were formatting and renaming).

Similar recent error with libpng: https://github.com/NixOS/nixpkgs/pull/362685 -- maybe related to clang-19?

Same thing with qt5.qtbase: https://github.com/NixOS/nixpkgs/pull/355140

So I guess we could just patch it like these, though I think it might be in the vendored wxWidgets

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/4j8zfplg6y32fan9ik05z4kg6rp7qav2-source`

## Notify maintainers

@kimat @pyrox0

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368673
