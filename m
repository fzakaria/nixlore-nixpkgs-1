From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox on darwin pulls in pipewire, causes eval error
Date: Thu, 19 Dec 2024 15:40:15 +0000
Message-ID: <366581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366581
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
```text
 error: Package ‘pipewire-1.2.6’ in /nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source/pkgs/development/libraries/pipewire/default.nix:223 is not available on the requested hostPlatform:
hostPlatform.config = "aarch64-apple-darwin"
```
## Steps To Reproduce
```nix
{ pkgs, ... }:
{
  config = {
    programs.firefox = {
      enable = true; # https://nix-community.github.io/home-manager/options.xhtml#opt-programs.firefox.enable
    };
  };
}
```
## Expected behavior

The code should enable Firefox.

## Screenshots

## Additional context

## Metadata
```console
$ nix-shell --packages nix-info --run "nix-info --markdown"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/9bdl6wa2qck3q0f7l892plk5lwy3pvx1-source`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366581
