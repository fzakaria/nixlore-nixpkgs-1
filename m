From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixpkgs.config.allowUnfree = true` noop after rebuild when `nix.channel.enable = false`
Date: Fri, 15 Nov 2024 16:08:54 +0000
Message-ID: <356209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356209
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Using a flake-based NixOS config, so have set `nix.channel.enable = false`. Since doing so, running, say `nix-shell -p google-chrome` throws an error due to unfree license, advising to set `nixpkgs.config.allowUnfree = true`, which is already set.

This does not prevent `nixos-rebuild` from installing unfree software, just subsequent commands run on the rebuilt system.

Currently adding `NIXPKGS_ALLOW_UNFREE=1` to `environment.sessionVariables` as a workaround.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Have the following in NixOS flake:
```Nix
 config = {
    nixpkgs.config.allowUnfree = true;
    nix = {
      channel.enable = false; # Unnecessary due to flake but enabled by default
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
```
2. Rebuild flake and run `nix-shell -p google-chrome`
3. Nix refuses to evaluate due to unfree license.

## Expected behavior

`nix-shell` allows the evaluation of unfree packages due to `nixpkgs.config.allowUnfree` being set to `true`.

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`

## Notify maintainers

@roberth
@SuperSandro2000

(Apologies, you guys seemed the best fit to tag as Sandro committed to nix.nix last and Robert most frequently -- apologies if in error)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356209
