From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Thu, 10 Oct 2024 04:22:34 +0000
Message-ID: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Discovering this bug was quite a doozy. `hypridle.service` is not actually wanted by `graphical-session.service` because it's not linked in `/etc/systemd/user/graphical-session.target.wants/`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `programs.hypridle.enable`
2. `systemctl --user list-dependencies graphical-session.target`

### Expected behavior
A clear and concise description of what you expected to happen.

hypridle.service should be wanted by graphical-session.target

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

The upstream intention appears to be that hypridle starts with `graphical-session.target`. This, however, is only useful if you want all of your sessions to have hypridle running which is likely not the case if you have any desktop session other than hyprland.

I personally solve this by introducing a `hypr-session.target` which wants `graphical-session.target` (you need something like this in order to even be able to start `graphical-session.target` anyways) but that requires me to configure hyprland to start and stop this target.

Honestly at this point, I think the hypridle option should simply be removed. Enabling hypridle is not something NixOS can reasonably handle for the user at this moment.

Perhaps we can get upstream to make such a `hypr-session.target` an official thing and add logic to the compositor to handle it so that the target works without any hyprland user config similar to the systemd env vars integration.

### Notify maintainers

@fufexan @JohnRTitor @wozeparrot

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347651
