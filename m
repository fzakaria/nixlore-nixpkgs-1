From: "bricked-dev" <bricked-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxpwa: missing support for custom runtimes
Date: Wed, 25 Sep 2024 14:06:22 +0000
Message-ID: <344442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344442
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `pkgs.firefoxpwa`.
2. Symlink `~/.local/share/firefoxpwa/runtime` to `librewolf`
3. Install a PWA like `firefoxpwa site install https://regex101.com/static/assets/manifest.webmanifest`
4. Run the PWA
5. The PWA is run using Firefox, not LibreWolf.

### Expected behavior
I would like to use `librewolf` as runtime instead. There are two ways to accomplish htis.

1. Make it possible to override the binary in the following line. https://github.com/NixOS/nixpkgs/blob/babc25a577c3310cce57c72d5bed70f4c3c3843a/pkgs/by-name/fi/firefoxpwa/package.nix#L87
2. Remove the immutable runtime alltogether and instead source from `~/.local/share/firefoxpwa/runtime`

### Additional context
Discussion about packaging and immutable runtime: https://github.com/filips123/PWAsForFirefox/issues/204-

`librewolf-unwrapped/lib/librewolf` exposes `librewolf-bin` instead of `firefox-bin`. Depending on how PWAsForFirefox sources the immutable runtime binary, it may need to be symlinked as `firefox-bin`.

### Notify maintainers

@adamcstephens @camillemndn @pasqui23

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240921.9357f4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - nixpkgs: `/nix/store/y6205wq8hxvpqvl8l9d1n9xah01kg0lq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344442
