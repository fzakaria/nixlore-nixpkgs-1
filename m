From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [osu-lazer-bin] File picker can't access any files or home directories
Date: Thu, 09 Jan 2025 19:59:35 +0000
Message-ID: <372467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372467
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The file picker used in the beatmap editor and else starts at `/home`, and when you try to click into your home directory, the picker widget flashes red. Of the few folders you can get to, all show up empty.

## Steps To Reproduce

Steps to reproduce the behavior:

(This seems to occur everywhere there's a file picker, but the beatmap editor is a common example that comes to mind.)
1. Launch the game, and skip through the initial setup wizard if applicable.
2. Open the beatmap editor. (osu! "cookie" logo -> edit -> beatmap editor)
3. The beatmap editor will open to the setup tab. Open the file picker to select a BGM audio or background image file.

## Expected behavior

The file picker should show the contents of your home directory, and allow you to navigate to and select a file from the file system.

## Screenshots

https://github.com/user-attachments/assets/6a6e0822-9840-4772-b986-00306ff7186b

## Additional context

I have the game installed from the `nixos-unstable` branch via home-manager, but just for good measure, I removed it from my home-manager `home.packages`, added it to my NixOS `environment.systemPackages`, and did a `nh os test -u` before trying again and getting the same result.

As I was reviewing and sanity-checking this issue, I tried running osu! from the command line, and this log message got printed:
```sh
~ via  v3.12.7 took 12s 
nu ❯ which osu!
╭───┬─────────┬─────────────────────────────────┬──────────╮
│ # │ command │              path               │   type   │
├───┼─────────┼─────────────────────────────────┼──────────┤
│ 0 │ osu!    │ /run/current-system/sw/bin/osu! │ external │
╰───┴─────────┴─────────────────────────────────┴──────────╯

~ via  v3.12.7 
nu ❯ osu!
/usr/bin/xdg-mime: line 863: qtpaths: command not found
```
## Metadata
```sh
~ via  v3.12.7 
nu ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 24.11 (Vicuna), 24.11.20250106.3f0a8ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/fz4h8yz3qr83p6cfhisgj02knjqg6nxs-source`
```
## Notify maintainers

@gepbird @stepbrobd @Guanran928

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372467
