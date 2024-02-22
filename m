From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evolution: on Sway, adding calendars to Gnome-calendar fails with strange error
Date: Thu, 22 Feb 2024 09:33:04 +0000
Message-ID: <290610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290610
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Adding a calendar in gnome-calendar results in the following log output:
```
Error saving source: The name org.gnome.evolution.dataserver.Sources5 was not provided by any .service files
```
Note there is no user warning pop-up or anything visible for the user.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix run nixpkgs#gnome.gnome-calendar`: this opens the app while keeping the console open to show logs
2. Add a calendar using a `.ics` file or link
3. Finish the process by clicking the "Add calendars" button
4. Observe the log output. Note that when the link/file leads to more than one calendar, there are as many errors as there are calendars.

### Expected behavior
Not that

### Additional context
See #290600 for a similar error. I'm now starting to think this is more of a Sway issue.

### Notify maintainers
@bobby285271 @hedning

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05.20240129.97b17f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290610
