From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cemu-ti segfaults with Qt 6.8
Date: Tue, 19 Nov 2024 03:00:21 +0000
Message-ID: <357141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357141
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When running CEmu (cemu-ti) under Nixpkgs with Qt6 version 6.7, I can drag and drop docks just fine if I add `--platform xcb` (due to a bug with Qt docks and Wayland). On a commit of Nixpkgs with Qt 6.8, dragging a dock from a separate window onto the main window causes a segfault, no matter if I include the flag or not.

## Steps To Reproduce

Note: The steps are only relevant to Linux, and may or may not segfault on MacOS.

Steps to reproduce the behavior:

1. Run `nix run nixpkgs/24.05#cemu-ti -- --platform xcb`
2. If disabled, go to one of the menus and enable UI Edit Mode
3. Drag and drop a dock, like the Keypad, outside of the main window
4. Try to drag it back into the main window

5. Run `nix run nixpkgs/dc460ec76cbff0e66e269457d7b728432263166c#cemu-ti -- --platform xcb` (the commit I tested it on)
6. Repeat steps 2-4

## Expected behavior

Dragging the dock back into the main window should not cause a segfault.

## Screenshots

Working:
TODO: Do this tomorrow

Not working:

https://github.com/user-attachments/assets/e39191e8-0d39-4216-8194-84a049c4719c

https://github.com/user-attachments/assets/4bfad757-bf8c-4b2e-834c-ff2edce2a1b7

## Additional context

I [submitted an issue upstream](https://github.com/CE-Programming/CEmu/issues/502), it got closed because CEmu still uses Qt 6.7 and doesn't support Qt 6.8 at all.

Possible solutions, in order from least favorable to most favorable:
1. Maintain a fork of CEmu just for Qt 6.8 compatibility
2. Maintain a copy of Qt 6.7 just for this package
3. Drop cemu-ti
4. Mark cemu-ti as broken on Linux. Will need to be tested on MacOS to see if it should be marked as broken too.

## Metadata

TODO: Do this tomorrow

## Notify maintainers

I won't ping luc65r as [they are stepping down](https://github.com/NixOS/nixpkgs/pull/356536). I will be the future maintainer.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357141
