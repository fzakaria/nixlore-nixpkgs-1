From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Epiphany (Gnome Web) crash when displaying "ask-for-default" browser dialog
Date: Thu, 26 Dec 2024 16:48:52 +0000
Message-ID: <368377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368377
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

With version 47.2 of epiphany on nixos-24.11, the web browser crash with SIGTRAP on first launch, when it tries to display the "Would you make epiphany the default browser" dialog.

It does not happen on previous epiphany's version (`nix run nixpkgs/nixos-24.05#epiphany`) nor on the flatpak package of the same version.

## Steps To Reproduce

`dconf reset /org/gnome/epiphany/ask-for-default` or `dconf write /org/gnome/epiphany/ask-for-default true` in a system that has run epiphany yet.

I think it would happens on a new fresh install (It happened on my computer that does impermanence on /home partition)

## Expected behavior

The dialog to ask for the default browser to display fine, or at least, epiphany to not crash.

## Way to bypass the issue

`dconf write /org/gnome/epiphany/ask-for-default false`

I've added this line to my declarative nixos config for dconf keys, but I wanted to make an issue in case other people experience the same problem.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368377
