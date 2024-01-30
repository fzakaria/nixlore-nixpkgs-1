From: "ybreakthings" <ybreakthings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: display-manager fails to detect hardware after upgrade
Date: Tue, 30 Jan 2024 05:52:14 +0000
Message-ID: <284923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284923
X-GitHub-Login: ybreakthings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After running `sudo nixos-rebuild switch --upgrade` on the `nixos-unstable` channel, I am no longer presented the GUI login after reboot. I am still able to login via TTY but unable to manually start a GUI session.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Upgrade to latest on nixos-unstable and reboot.

### Expected behavior

The GUI login screen shows up and I can login.

### Additional context

I suspect this is related to https://github.com/NixOS/nixpkgs/pull/278680. I have tried rolling back to a stable kernel (6.6.14) and the issue persisted. 

Here are the logs from a boot where it is not working. You can see it is not emitting any log lines as you would expect.
```sh
$ journalctl -u display-manager -b -3
Jan 29 21:05:04 nixos-minipc systemd[1]: Starting Display Manager...
Jan 29 21:05:04 nixos-minipc systemd[1]: Started Display Manager.
Jan 29 21:05:04 nixos-minipc sddm[1605]: Initializing...
Jan 29 21:05:04 nixos-minipc sddm[1605]: Starting...
Jan 29 21:05:04 nixos-minipc sddm[1605]: Logind interface found
Jan 29 21:08:22 nixos-minipc systemd[1]: Stopping Display Manager...
Jan 29 21:08:22 nixos-minipc sddm[1605]: Signal received: SIGTERM
Jan 29 21:08:22 nixos-minipc systemd[1]: display-manager.service: Deactivated successfully.
Jan 29 21:08:22 nixos-minipc systemd[1]: Stopped Display Manager.
Jan 29 21:08:22 nixos-minipc systemd[1]: display-manager.service: Consumed 20ms CPU time, 18.7M memory peak, 0B memory swap peak, read 31.7M from disk, written 0B to disk, no IP traffic.
```

Here is the diff between two working revisions: https://gist.github.com/ybreakthings/30ecb4db3e1f54ff41eaec430dbeaa92

### Notify maintainers

@abbradar @ttuegel 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284923
