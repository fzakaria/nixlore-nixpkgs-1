From: "samhpickering" <samhpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: less error on default configuration if missing vim on path
Date: Tue, 11 Jun 2024 20:15:00 +0000
Message-ID: <319128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319128
X-GitHub-Login: samhpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The default NixOS configuration uses [lesspipe as a preprocessor for less](https://github.com/NixOS/nixpkgs/blob/8d7a6772b41a66ca43478df7f8b39574884658b5/nixos/modules/programs/less.nix#L95).
lesspipe looks for various tools (bat, batcat, pygmentize, source-highlight) on the path and falls back to the included vimcolor and code2color scripts if none are found.
vimcolor assumes vim is available on the PATH and outputs an error message if it is not found.
This means using less on a default NixOS install without vim produces an error message (but otherwise fails gracefully).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup a default NixOS install
2. Do not install bat, batcat, pygmentize, source-highlight, or vim
3. `less /etc/nixos/configuration.nix`

### Expected behavior
Either lesspipe includes vim as a dependency, vimcolor is not enabled by default, or [lesspipe is not configured by default](https://github.com/NixOS/nixpkgs/issues/309599).

### Additional context
Before 2e2671126e2e1af4621e31c159f1a32b0ef8a903 (#254409) lesspipe was wrapped.
lesspipe attempts to add its own directory to the path [here](https://github.com/wofr06/lesspipe/blob/872331c0862710e0e9c5f052e15e14b90b665461/lesspipe.sh#L847).
When wrapped, this failed as the name of the wrapped script did not match, so vimcolor was never found on the PATH.
(also code2color, the other included colorizer)
After 2e2671126e2e1af4621e31c159f1a32b0ef8a903 lesspipe is no longer wrapped, and successfully adds its store directory to PATH.
vimcolor is found on the PATH, and is used as a colorizer if bat, batcat, pygmentize, or source-highlight are not found.
vimcolor errors if vim is not found on the PATH.

### Notify maintainers

@martijnvermaat is listed as maintainer but appears to be inactive

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319128
