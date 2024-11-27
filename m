From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bottles: Steam runtime error
Date: Wed, 27 Nov 2024 03:36:41 +0000
Message-ID: <359483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359483
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Running a Proton bottle with Steam runtime enabled does not work.
## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch `bottles`
2. Create a bottle, change it to a Proton runner like Proton-GE
3. Enable Steam Runtime if unchecked
4. Launch an executable and see error in terminal
5. Uncheck Steam Runtime, runs as expected.

## Expected behavior

The bottle runs with the Steam runtime

## Screenshots
```
21:05:15 (INFO) Launching an executable…
21:05:15 (INFO) Using Steam runtime scout

steam-runtime-identify-library-abi: Failed to execute child process ?/sbin/ldconfig? (No such file or directory)
run.sh[492435]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
run.sh[492435]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
env: /home/keenan/.local/share/Steam/ubuntu12_32/steam-runtime/lib/x86_64-linux-gnu/libattr.so.1: version `ATTR_1.3' not found (required by env)
21:05:35 (INFO) Setting Key use_steam_runtime=False for bottle test…
```
## Additional context

This may have been an issue before the latest Bottles package update, but I only just moved to the native Bottles package after being a Flatpak version user. I didn't notice this issue when [reviewing the latest package update](https://github.com/NixOS/nixpkgs/pull/353501). [My Steam config is here](https://github.com/keenanweaver/nix-config/blob/main/modules/apps/steam/default.nix). The Steam Runtime (Scout) package is installed in Steam.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 25.05 (Warbler), 25.05.20241125.4633a7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/frfyxcpzsdasdin76x83krbhpgkis8b0-source`
## Notify maintainers
@Gliczy

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359483
