From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lint on broken recursion structure
Date: Fri, 17 May 2024 03:22:54 +0000
Message-ID: <312345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312345
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It's possible to write something like:

```nix
{somePackageName, stdenv}:
stdenv.mkDerivation {
  pname = "some-package-name";
  # ...
  passthru.someOtherThing = pkgs.callPackage ./something.nix { inherit somePackageName; };
}
```

where something in `passthru` doesn't follow the containing derivation's `overrideAttrs` properly due to broken recursion structure. The correct code here would be:

```nix
{somePackageName, stdenv}:
stdenv.mkDerivation (finalAttrs: {
  pname = "some-package-name";
  # ...
  passthru.someOtherThing = pkgs.callPackage ./something.nix { somePackageName = finalAttrs.finalPackage; };
})
```

I would like to have an automated lint that rejects code that exhibits this broken recursion structure: `passthru` referring to the parent derivation but the passthru attrs get the parent derivation from other means than `finalAttrs.finalPackage`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312345
