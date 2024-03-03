From: "Knifa" <Knifa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 6 can't open any applications with permission error
Date: Sun, 03 Mar 2024 17:18:32 +0000
Message-ID: <293053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293053
X-GitHub-Login: Knifa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Plasma 6 (i.e., panels, desktop, etc.) won't open any applications at all, failing with a notification saying something like "You don't have permissions to execute this application". I was able to "escape" by creating a shortcut on the desktop to just `konsole` which opened successfully. Running `plasmashell --replace` solves the problem. SDDM or some such missing the correct PATH or env?

Last working commit I could figure out for me is `9daae56550c8883757d122c0fb1188f24ccfe7fd` and at least broken for me by again `219c7a812bbad89c2be78e05c32fd80068c01a27`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use Plasma 6.
2. Bump nixpkgs to `219c7a812bbad89c2be78e05c32fd80068c01a27` onwards and rebuild.
3. Reboot.
4. Try to open any application via the launcher, icons, etc.
5. Observe permission errors.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@NickCao: possibly related to your PRs?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240228.34bab06`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3vbnwzwngxs40lp8jfg3bcxcvfap4ifj-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293053
