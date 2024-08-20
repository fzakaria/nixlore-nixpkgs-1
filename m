From: "FireFragment" <FireFragment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zed editor tries to auto-update
Date: Tue, 20 Aug 2024 11:31:36 +0000
Message-ID: <336047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336047
X-GitHub-Login: FireFragment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Zed editor from nixpkgs automatically downloads updates and lets users install them (and obviously fails).
It shows related messages in the statusbar, such as `Downloading updates` or `Click to restart and update`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Zed from Nixpkgs, that is not the newest Zed (in my case Zed 0.141.3)
2. See the statusbar message `Downloading updates`

### Expected behavior
Zed shouldn't try to download the updates. The fix should be really simple, it's just a matter of setting the `ZED_UPDATE_EXPLANATION` environment variable, which disables auto-update as described in the official [Notes for packaging Zed](https://zed.dev/docs/development/linux#notes-for-packaging-zed)

### Screenshots

![Screenshot_20240820_132202](https://github.com/user-attachments/assets/013ace33-de30-40eb-aff2-dab8aa121e06)
### Notify maintainers

@GaetanLepage @niklaskorz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336047
