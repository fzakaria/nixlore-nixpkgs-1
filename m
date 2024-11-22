From: "YR-ZR0" <YR-ZR0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty - finder does not have permission to open null
Date: Fri, 22 Nov 2024 17:34:42 +0000
Message-ID: <358208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358208
X-GitHub-Login: YR-ZR0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

kitty terminal does not launch on MacOS Sequoia 15.1.1, launching the kitty.app file in any way results in 
`The application Finder/Dock does not have permission to open "(null)".`

## Steps To Reproduce

Steps to reproduce the behaviour:

1. define kitty as a package in your nix config
2. run `darwin-rebuild switch --flake flake.nix`
3. Attempt to launch kitty in any form using the app entry

## Expected behaviour

Kitty Launches successfully

## Additional context

Kitty was launching before the latest update to 15.1.1

There were some under-the-hood changes made to how Apple runs unsigned software
https://developer.apple.com/news/?id=saqachfa

Some steps tried were:
- running `codesign` to resign the app
- Running `xattr` to remove any kind of marker, such as the quarantine marker

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/69bhrhj8imx84l6zvdz0zmh3qc8ykwvd-source
```
## Notify maintainers
@Luflosi @rvolosatovs @tex @kashw2 
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358208
