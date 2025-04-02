From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: code-cursor: app fails to launch when clicking the icon
Date: Wed, 02 Apr 2025 17:49:02 +0000
Message-ID: <395542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395542
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The `code-cursor` package installs a `.desktop` file where the `Exec=` key points directly to the raw application binary (`$out/share/cursor/cursor`) instead of the Nix wrapper script (`$out/bin/cursor`).

This causes the application to fail when launched from a desktop environment (like Gnome) because the necessary environment is not set up.

Running the wrapper script (`$out/bin/cursor`) directly from a terminal works correctly.

### Steps to reproduce

1. Attempt to launch Cursor by clicking its icon.
2. Observe that the application window does not appear.
3. Open a terminal and run the wrapper script directly using its full store path (find it via `which cursor`). Observe that Cursor launches successfully.
4. In the terminal, attempt to run the raw binary directly using its full store path (`$out/share/cursor/cursor`). Observe the failure and error messages.

### Expected behaviour

Clicking the Cursor application icon should launch the application successfully.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

these 7 paths will be fetched (0.77 MiB download, 10.28 MiB unpacked):
  /nix/store/p751fjd81h3926ivxsq0x20lz5j7yscc-file-5.45
  /nix/store/gnd8f9h2ycxrfrvrga508c4n9cxy6720-gcc-wrapper-13.3.0
  /nix/store/d8qbcrirc6jidfacy0qa50zy07i15xcz-gnu-config-2024-01-01
  /nix/store/m3da56j3r7h4hp0kr8v1xsnk16x900yf-gnumake-4.4.1
  /nix/store/9wwkzvmrlv43y71rbw8sbh9bamc62a16-patchelf-0.15.0
  /nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux
  /nix/store/i9ymkbklv1q9yzl7wwx7300wbkqdln0r-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/d8qbcrirc6jidfacy0qa50zy07i15xcz-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/p751fjd81h3926ivxsq0x20lz5j7yscc-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/gnd8f9h2ycxrfrvrga508c4n9cxy6720-gcc-wrapper-13.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/m3da56j3r7h4hp0kr8v1xsnk16x900yf-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9wwkzvmrlv43y71rbw8sbh9bamc62a16-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i9ymkbklv1q9yzl7wwx7300wbkqdln0r-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/szfi0xd0cwdaldhkp8vlgi7jfv662nmd-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.9, NixOS, 24.11 (Vicuna), 24.11.20250330.7ffe0ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos-23.11, unstable"`
 - nixpkgs: `/nix/store/szpwkdrxwjkd3hwi8cqviscfdgg2jzz5-source`

### Notify maintainers

@sarahec 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395542
