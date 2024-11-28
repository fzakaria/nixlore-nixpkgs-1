From: "khsoh" <khsoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Migration to nerd-fonts fail
Date: Thu, 28 Nov 2024 03:38:34 +0000
Message-ID: <359731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359731
X-GitHub-Login: khsoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The new commit: https://github.com/NixOS/nixpkgs/commit/de4dbc58fdeb84694d47d6c3f7b9f04a57cc4231
caused a problem with my nix-darwin configuration.nix file that had the following code:
```
  fonts.packages = with pkgs;
  [
    (nerdfonts.override { fonts = [ "FiraMono" ]; })
  ];
```
Building with `darwin-rebuild switch` reports the following error:

`error: nerdfonts has been separated into individual font packages under the namespace nerd-fonts`

I tried replacing `nerdfonts` with `nerd-fonts`.  That did not work - the error was:

`error: function 'anonymous lambda' called with unexpected argument 'fonts'`

## Steps To Reproduce

See description

## Expected behavior

`darwin-rebuild switch` should work.

## Screenshots

none
## Additional context

Running on macOS 15.1.1 (24B91)

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359731
