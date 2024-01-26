From: "V-Mann-Nick" <V-Mann-Nick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome shell crashes st_theme_node_lookup_shadow
Date: Fri, 26 Jan 2024 20:30:38 +0000
Message-ID: <284095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284095
X-GitHub-Login: V-Mann-Nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The gnome shell crashes for me from time to time and I land in GDM and my session has been terminated. I believe this has mostly happened when the computer would suspend while having full screen youtube open in firefox. At least I can recall three instances of waking up, after falling asleep to Youtube and seeing the GDM login screen.

### Steps To Reproduce

Steps to reproduce the behavior:
- Have Youtube video running in fullscreen in firefox
- Let the video finish
- Don't touch computer
- When coming back after suspending gnome crashed and greeted by GDM

I just was able to reproduce this with intent.

### Expected behavior

Gnome does not crash.

### Additional context

I followed [this advice](https://discourse.nixos.org/t/how-to-investigate-gnome-crashing/19726/2) by @jtojnar  on how to debug gnome crashes. Unfortunately I don't have any experience with debugging this kind of an issue (or any C code for that matter). Here is the coredump and the gdb full stack trace with debug symbols:

[dump.txt](https://github.com/NixOS/nixpkgs/files/14069038/dump.txt)
[gdb.txt](https://github.com/NixOS/nixpkgs/files/14069039/gdb.txt)

Extensions:

- vitals
- screenshot-window-sizer
- removable-drive-menu
- native-window-placement
- quick-settings-tweaker
- gsconnect
- just-perfection
- hibernate-status-button
- appindicator
- quick-lang-switch
- swap-finger-gestures-3-to-4
- runcat
- primary-input-on-lockscreen
- noannoyance-fork
- user-avatar-in-quick-settings
- battery-time
- autohide-battery
- containers
- blur-my-shell

### Notify maintainers

@bobby285271 
@jtojnar 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0-zen3, NixOS, 23.11 (Tapir), 23.11.20240124.a77ab16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

**Edit: Found way to reproduce on my machine**

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284095
