From: "mdekstrand" <mdekstrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pandoc closure size has exploded again
Date: Mon, 30 Oct 2023 16:42:07 +0000
Message-ID: <264399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264399
X-GitHub-Login: mdekstrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Pandoc package has an extremely large closure size (over 5GB, see [Hydra log](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.pandoc.x86_64-linux#tabs-charts)).

### Steps To Reproduce
Steps to reproduce the behavior:
1. install Pandoc
2. observe 5GB taken up in the nix store

### Expected behavior
Pandoc installs a much smaller set of dependencies actually needed at runtime.

### Screenshots
Hydra log linked above shows the closure size.

### Additional context

This was previously discussed in #34376, where it appears to have been fixed.

On Aug. 17, a new build of Pandoc ballooned its closure size from ~250MB to over 5GB: <https://hydra.nixos.org/build/231799723#tabs-summary>. It has been larger ever since.

Looking at the Git log, c1b77b8641b9943b6532dff178dd268b3b7d4d92 by @sternenseemann, or the infrastructure changes this commit applies, may be the trigger? It's the Aug. 17 log most likely to touch Pandoc (and thus this issue is probably not Pandoc-specific).

### Notify maintainers

@maralorn?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264399
