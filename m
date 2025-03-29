From: "louseifert" <louseifert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/MODULENAME: BUG TITLE PowerManagement issue, black screen after system goes into lock screen.
Date: Sat, 29 Mar 2025 10:22:35 +0000
Message-ID: <394259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394259
X-GitHub-Login: louseifert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

The system wouldn't recover from the blank screen forcing a restart, this has happened with a direct X app, and it has happened with a vm running.. 

### Steps to reproduce

Have something that is using the graphics card running, blender, or other application and let it go into sleep, steam just happened to be open and isn't the cause of the crash, as I hadn't used it to launch the graphics app. It was running in wine though. 

### Expected behaviour

will not recover blank screen forced to restart uncleanly.

### Screenshots

_No response_

### Relevant log output

```console
r 29 05:11:49 nixos chromium[3078]: src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
Mar 29 05:11:49 nixos chromium[3078]: src/gbm_drv_common.c:131: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000
Mar 29 05:11:55 nixos systemd[1]: systemd-localed.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit systemd-localed.service has successfully entered the 'dead' state.
Mar 29 05:11:58 nixos dbus-daemon[1586]: [system] Failed to activate service 'net.hadess.PowerProfiles': timed out (service_start_timeout=25000ms)
Mar 29 05:12:06 nixos baloorunner[3032]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Mar 29 05:12:06 nixos baloorunner[3032]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Mar 29 05:12:06 nixos baloorunner[3032]: qt.dbus.integration: Could not find slot Krunner1Adaptor::Teardown
Mar 29 05:12:06 nixos kwin_wayland[2497]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Mar 29 05:12:06 nixos kwin_wayland[2497]: qt.dbus.integration: QDBusConnection: couldn't handle call to Teardown, no slot matched
Mar 29 05:12:06 nixos kwin_wayland[2497]: qt.dbus.integration: Could not find slot Krunner1Adaptor::Teardown
Mar 29 05:12:08 nixos cupsd[2911]: Saving subscriptions.conf...
Mar 29 05:12:13 nixos systemd[2166]: Started Konsole - Terminal.
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit UNIT has finished successfully.
░░ 
░░ The job identifier is 379.
Mar 29 05:12:20 nixos sudo[6701]:    noone : TTY=pts/0 ; PWD=/home/noone ; USER=root ; COMMAND=/run/current-system/sw/bin/bash
Mar 29 05:12:20 nixos sudo[6701]: pam_unix(sudo:session): session opened for user root(uid=0) by noone(uid=1000)
Mar 29 05:12:33 nixos drkonqi-coredump-processor[2649]: "/run/media/noone/5fb167b4-8e44-41fb-b5d7-9a078f0884ba/SteamLibrary/steamapps/common/Proton - Experimental/files/b>
Mar 29 05:12:33 nixos systemd[2166]: Started Launch DrKonqi for a systemd-coredump crash (PID 2649/UID 1000).
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit UNIT has finished successfully.
░░ 
░░ The job identifier is 397.

Mar 29 05:12:33 nixos drkonqi-coredump-launcher[6711]: Unable to find file for pid 32248 expected at "kcrash-metadata/wine64-preloader.2616a6da873149149e7873c593ecc8d5.32>
Mar 29 05:12:33 nixos systemd[2166]: Started Launch DrKonqi for a systemd-coredump crash (PID 2649/UID 1000).
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit UNIT has finished successfully.
░░ 
lines 2943-2986/3128 95%
```

### Additional context

_No response_

### System metadata

Log files are listed above. 

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 24.11 (Vicuna), 24.11.716027.f0946fa5f1fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394259
