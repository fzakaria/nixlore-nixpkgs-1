From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to add Flathub repository
Date: Wed, 25 Dec 2024 09:45:49 +0000
Message-ID: <368086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368086
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Encountering error while adding Flathub repo
**Description**
I added these lines inside `/etc/nixos/configuration.nix`
```
services.flatpak.enable = true;
environment.systemPackages = with pkgs; [
 flatpak
];
systemd.services.flatpak-repo = {
  wantedBy = [ "multi-user.target" ];
  path = [ pkgs.flatpak ];
  script = ''
    flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
  '';
};
```
And I also tried adding Flathub repository manully:
`$ flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo`
But, I'm getting this error with every kind of flatpak commands which says:
`error: While opening repository /var/lib/flatpak/repo: opening repo: openat(config): No such file or directory`
But, there are folder and files inside `/var/lib/flatpak/repo` which are:
`exports` `objects` `tmp`
## Expected behavior
It is supposed to add Flathub repo and I should be able to install packages as per NixOS Wiki
https://nixos.wiki/wiki/Flatpak
## Additional Information
Desktop Environment: KDE Plasma 6 (wayland)
OS: NixOS 24.11.711349.394571358ce8 (Vicuna) x86_64

---

DISCLAIMER: I'm newbie to Github, Linux and NixOS. Kind of forcing myself to adjust/ learn.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368086
