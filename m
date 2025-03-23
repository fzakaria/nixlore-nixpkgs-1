From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs-lib.formats: test format types
Date: Sun, 23 Mar 2025 17:57:13 +0000
Message-ID: <392465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392465
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary

We should tests the types of all formats, to ensure that the module system doesn't let more or less through than what the format generators expect.

### Motivation

I stumbled upon an issue earlier with `pkgs.formats.hocon`, where it didn't allow me to set `_includes` as [specified in the docs](https://nixos.org/manual/nixos/stable/#sec-settings-nix-representable), because the nixos module wouldn't accept it's type. The `_includes` functionality is [well tested through the format generator](https://github.com/NixOS/nixpkgs/blob/cb5734a5509ac9a35ec5011918e00077d87a0529/pkgs/pkgs-lib/formats/hocon/test/comprehensive/default.nix#L74), but there is no test to ensure that the type agrees. And AFAIK, none of the format types have been tested in isolation (although many are being indirectly tested in `nixosTests` through modules that use the format type).

I think it would be a good addition to create such tests for all formats, maybe by leveraging `lib.evalModules`.

Maintainer pings: @h7x4 @Stunkymonkey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392465
