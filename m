From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ctagsWrapped: rewrite to use callPackage injection and be a derivation
Date: Tue, 26 Mar 2024 16:27:35 +0000
Message-ID: <299245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299245
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`ctagsWrapped` was a bit of an odd duck. It used [`callPackage` in all-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L18451) but it returns an attrset with the real derivation in the `ctagsWrapped` inner value.

I rewrote this expression so now it returns a derivation. Due to `callPackage` and default arguments, is still overrideable in the same way as before, and features the same attrset as previously exposed through the use of `passthru`.

The code is formatted with `nixfmt-rfc-style`, as every line would be changed anyway due to indentation changes.

`writeScriptBin` is a super-thin wrapper on top of `writeTextFile`, and I needed access to `writeTextFile`'s `derivationArgs` parameter, so that's why that change occurred.

This also happens to remove a top-level `with` statement.
- #208242 

## Things done

- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review rev HEAD`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/299245
base-commit: 3bb855986fa24e8ff70f7e8326b464e3b59e56ad
