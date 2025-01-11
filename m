From: "ArtemYurlov" <ArtemYurlov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow patches to chromium package
Date: Sat, 11 Jan 2025 17:38:10 +0000
Message-ID: <372993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372993
X-GitHub-Login: ArtemYurlov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The problem
At the moment we cannot patch chromium, e.g. with something like
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.chromium.override {
  browser = pkgs.chromium.browser.overrideAttrs (oldAttrs: {
    patches = (oldAttrs.patches or []) ++ [ ./my_patch.patch ];
  });
}
```
this does not work because `chromium.browser` is hard-coded in a local scope before the final `stdenv.mkDerivation`, so it never sees the override.

## Solution
Add a `browser ? null` parameter as input in chromium/default.nix
```
{ newScope
# ...
, pkgs
, browser ? null
}:

let
  # Instead of unconditionally pulling chromium.browser from below,
  #    pick the "browser" we were passed if non-null, or use the default.
  chromium = rec {
    browser = if browser != null
      then browser
      else callPackage ./browser.nix {
        inherit ungoogled enableWideVine ...;
      };
  };
```
Please let me know if I'm missing an existing way to patch the browser.

Thanks!

cc @networkException @emilylange

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372993
