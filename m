From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ccache: stateful behavior when packages are added to `programs.ccache.packageNames`
Date: Tue, 07 May 2024 00:52:30 +0000
Message-ID: <309685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309685
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building NixOS from a clean slate with `nixos-install` fails if `programs.ccache` is enabled and packages are within the list in `programs.ccache.packageNames`. This is due to there being stateful behavior that requires `programs.ccache` to be enabled first, so that it creates the `ccache` cache folder (in `/var/cache/ccache` by default) that those packages need for compilation. I'm wondering if there's a Nixy way to make this not stateful.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `nixos-install` on a fresh system with `programs.ccache` enabled and one or more packages added to `programs.ccache.packageNames`.
2. The build of the package will fail.
3. Experience sadness.

### Expected behavior
Stateless compilation of the packages compiled with ccache.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309685
