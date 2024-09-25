From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onedrive client (via services.onedrive) exhausts GitHub API rate limit
Date: Wed, 25 Sep 2024 19:37:05 +0000
Message-ID: <344510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344510
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This is best described via a short backstory (also should help other people searching for this issue):
I was wondering why my GitHub API limit was exhausted within a minute or so after resetting and I could no longer `nix flake update`. A bit of investigation led me to a machine where I still had the onedrive client enabled via [`services.onedrive.enable = true;`](https://search.nixos.org/options?channel=24.05&show=services.onedrive.enable&from=0&size=50&sort=relevance&type=packages&query=services.onedrive.enable) but the auth for one user had expired (or been removed). This led to onedrive exiting immediately and the systemd service restarting (restart counter was close to 5000 within a few hours after the machine had booted).
Unfortunately onedrive checks for updates at each startup, using the GitHub API...


### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a NixOS 25.05 machine with `services.onedrive.enable = true;` configured
2. Configure onedrive for one user
3. ensure that the systemd service is running a onedrive client in the context of this user
4. bork/remove the auth credentials for this user
5. observe the  systemd serivce restarting every few seconds
6. observe the GitHub API limit being permanently exhausted (e.g. via `curl -I https://api.github.com/repos/NixOS/nixpkgs/commits/master`)

### Expected behavior
- onedrive should not check for updates at each startup
  - this is not useful as version is fixed by nixpkgs
  - upstream refuses to add a flag to disable the update check: https://github.com/abraunegg/onedrive/issues/2807
  - we should simply remove [these two lines responsible for the update check](https://github.com/abraunegg/onedrive/blob/5c086dd6ece36c5acd0ae666a16743f7d47e7fe9/src/main.d#L443-L444) during packaging
- the systemd service should have limits for restart in case of failure
  - maybe adjusting https://github.com/NixOS/nixpkgs/blob/f9e2eb32daacbd95447a800c0af231da919586a7/nixos/modules/services/networking/onedrive.nix#L55 is sufficient

### Additional context
While creating the PR to nixpkgs is straightforward I don't use onedrive actively and can't spend the time on testing the patch, hence I opted for creating this issue.

### Notify maintainers

@AndersonTorres (most recently added to https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/on/onedrive/package.nix)

### Metadata
NixOS 24.05 (x86-64) last updated ~mid-September 2024 (relevant Nix expressions haven't been touched for ~5 months)
Laptop with basic KDE install for office work, no fancy config/overlays/etc.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344510
