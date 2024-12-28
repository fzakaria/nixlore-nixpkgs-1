From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundlerUpdateScript: `gemset.nix` should be formatted via nixfmt
Date: Sat, 28 Dec 2024 22:37:41 +0000
Message-ID: <368941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368941
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`gemset.nix` as created by `bundlerUpdateScript` is not formatted by nixfmt, which seems a bit inconvenient.

## Steps To Reproduce

Run the update script for any package using `bundlerUpdateScript`, e.g.
```console
nix-shell maintainers/scripts/update.nix --argstr package cbor-diag
```
and observe that the resulting `gemset.nix` is not formatted.

## Expected behavior

It should be formatted.

I see at least the following two ways to do this:

 - Just do this in the update script here, i.e. like this:

   Diff```diff
   diff --git a/pkgs/development/ruby-modules/bundler-update-script/default.nix b/pkgs/development/ruby-modules/bundler-update-script/default.nix
   index 037aeef4a0e7..2135e42a2279 100644
   --- a/pkgs/development/ruby-modules/bundler-update-script/default.nix
   +++ b/pkgs/development/ruby-modules/bundler-update-script/default.nix
   @@ -7,6 +7,7 @@
      coreutils,
      git,
      nix,
   +  nixfmt-rfc-style,
    }:
    
    attrPath:
   @@ -21,6 +22,7 @@ let
            coreutils
            git
            nix
   +        nixfmt-rfc-style
          ]
        }
        set -o errexit
   @@ -39,6 +41,7 @@ let
        export BUNDLE_FORCE_RUBY_PLATFORM=1
        bundler lock --update
        bundix
   +    nixfmt gemset.nix
      '';
    in
    [
   ```
   Happy to open a PR for this.

 - Add this functionality to bundix.

## Notify maintainers

@manveru @zimbatm as bundix maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368941
