From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: easyeffects: preventing quick shutdown or reboot by provoking a stop job for user manager
Date: Mon, 10 Feb 2025 14:30:15 +0000
Message-ID: <380910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380910
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

On shutdown or reboot easyeffects systemd services provokes a stop job for the user manager service for 2 minutes until it gets gilled. Therefore I have a very slow reboot or shutdown. I found it is easyeffects because in the journal log for the boot I see that easyeffects systemd service doesn't stop but gets killed due to timeout.

### Steps to reproduce

Probably just enable easyeffects service

### Expected behaviour

Easyeffects systemd service exits emediately on shutdown 

### Screenshots

_No response_

### Relevant log output

```console
Feb 10 14:50:05 panther systemd[1493]: easyeffects.service: Consumed 1.794s CPU time, 128.5M memory peak, 10.2M memory swap peak.
Feb 10 14:50:05 panther systemd[1493]: easyeffects.service: Failed with result 'timeout'.
Feb 10 14:50:05 panther systemd[1493]: easyeffects.service: Control process exited, code=killed, status=15/TERM
Feb 10 14:50:05 panther systemd[1493]: easyeffects.service: Stopping timed out. Terminating.
Feb 10 14:48:35 panther .easyeffects-wr[651904]:         pipe_manager.cpp:1512        Remote error message: connection error
Feb 10 14:48:35 panther .easyeffects-wr[651904]:         pipe_manager.cpp:1511        Remote error res: Broken pipe
Feb 10 14:48:35 panther .easyeffects-wr[651904]: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
Feb 10 14:48:35 panther .easyeffects-wr[651904]: Unknown key gtk-modules in /home/robert/.config/gtk-4.0/settings.ini
Feb 10 13:10:06 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1512        Remote error message: unknown resource 175 op:2
Feb 10 13:10:06 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1511        Remote error res: No such file or directory
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1512        Remote error message: unknown resource 169 op:2
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1511        Remote error res: No such file or directory
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1512        Remote error message: unknown resource 169 op:2
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1511        Remote error res: No such file or directory
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1512        Remote error message: unknown resource 169 op:2
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1511        Remote error res: No such file or directory
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1512        Remote error message: unknown resource 169 op:2
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1511        Remote error res: No such file or directory
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1512        Remote error message: unknown resource 169 op:2
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1511        Remote error res: No such file or directory
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1512        Remote error message: unknown resource 169 op:2
Feb 09 04:04:39 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1511        Remote error res: No such file or directory
Feb 06 19:07:33 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1512        Remote error message: unknown resource 168 op:2
Feb 06 19:07:33 panther .easyeffects-wr[1589]:         pipe_manager.cpp:1511        Remote error res: No such file or directory
Feb 06 16:20:12 panther .easyeffects-wr[1589]: Using GtkSettings:gtk-application-prefer-dark-theme with libadwaita is unsupported. Please use AdwStyleManager:color-scheme instead.
Feb 06 16:20:10 panther .easyeffects-wr[1589]: Unknown key gtk-modules in /home/robert/.config/gtk-4.0/settings.ini
Feb 06 16:20:05 panther systemd[1493]: Started Bind mount /home/robert/Nextcloud/code/mynixos/dotfiles/.config/easyeffects at /home/robert/.config/easyeffects.
Feb 06 16:20:05 panther systemd[1493]: Starting Bind mount /home/robert/Nextcloud/code/mynixos/dotfiles/.config/easyeffects at /home/robert/.config/easyeffects...
Feb 06 16:20:04 panther systemd[1]: home-robert-.config-easyeffects.mount: Deactivated successfully.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2-cachyos, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`


### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380910
