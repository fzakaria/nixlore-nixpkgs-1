From: "ShockWave-1" <ShockWave-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression: in cockpit supporting applications cannot be used in cockpit because libexecdir cannot be found.
Date: Sat, 21 Dec 2024 09:53:52 +0000
Message-ID: <367053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367053
X-GitHub-Login: ShockWave-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description
Cockpit relies on multiple satellite applications to function properly however in 24.11 those no longer work because cockpit cannot find `libexecdir` to use those applications for its purposes. Purposes such as privilege escalation and adding cockpit-Applications to itself.
This all used to work in 24.05.

## Steps To Reproduce

Steps to reproduce the behavior:

### WebGUI
1. Add to configuration:
```
   environment.sessionPackages = pkgs.cockpit;
   services.cockpit = {
       enable = true;
       port = 9090;
   };
```
3. open in browser `127.0.0.1:9090` or `123.456.789.x:9090` on another machine and login.
4. Eith click on `Limited access` or `Turn on Administrative privileges` and watch it either restart or give an error that `libexec/cockpit-askpass` is missing.

Also inspect the side menu there should be more there. Things like Networking, Storage, Applications and Software Updates are missing. Although mostly not relevant to nixos they should be there and its a symptom of the problem.

### Terminal
1. with cockpit installed run `cockpit-bridge`
```
cockpit.packages-WARNING: Could not detect libexecdir
1097

{
  "capabilities": {
    "explicit-superuser": true
  },
  "command": "init",
  "os-release": {
    "ANSI_COLOR": "1;34",
    "BUG_REPORT_URL": "https://github.com/NixOS/nixpkgs/issues",
    "BUILD_ID": "24.11.20241210.a0f3e10",
    "CPE_NAME": "cpe:/o:nixos:nixos:24.11",
    "DEFAULT_HOSTNAME": "nixos",
    "DOCUMENTATION_URL": "https://nixos.org/learn.html",
    "HOME_URL": "https://nixos.org/",
    "ID": "nixos",
    "ID_LIKE": "",
    "IMAGE_ID": "",
    "IMAGE_VERSION": "",
    "LOGO": "nix-snowflake",
    "NAME": "NixOS",
    "PRETTY_NAME": "NixOS 24.11 (Vicuna)",
    "SUPPORT_END": "2025-06-30",
    "SUPPORT_URL": "https://nixos.org/community.html",
    "VARIANT": "",
    "VARIANT_ID": "",
    "VENDOR_NAME": "NixOS",
    "VENDOR_URL": "https://nixos.org/",
    "VERSION": "24.11 (Vicuna)",
    "VERSION_CODENAME": "vicuna",
    "VERSION_ID": "24.11"
  },
  "version": 1,
  "packages": {
    "shell": null,
    "sosreport": null,
    "static": null,
    "metrics": null,
    "base1": null,
    "playground": null,
    "selinux": null,
    "system": null,
    "users": null
  }
}
```
note: `cockpit.packages-WARNING: Could not detect libexecdir`

3. press enter:
```
Traceback (most recent call last):
  File "/nix/store/m2l2bnrdfj14aymr82ia1jn45rxvyg6f-cockpit-328/lib/python3.12/site-packages/cockpit/protocol.py", line 130, in consume_one_frame
    length = int(data[:newline])
             ^^^^^^^^^^^^^^^^^^^
ValueError: invalid literal for int() with base 10: b''

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/m2l2bnrdfj14aymr82ia1jn45rxvyg6f-cockpit-328/bin/.cockpit-bridge-wrapped", line 8, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/m2l2bnrdfj14aymr82ia1jn45rxvyg6f-cockpit-328/lib/python3.12/site-packages/cockpit/bridge.py", line 315, in main
    run_async(run(args), debug=args.debug)
  File "/nix/store/m2l2bnrdfj14aymr82ia1jn45rxvyg6f-cockpit-328/lib/python3.12/site-packages/cockpit/_vendor/systemd_ctypes/event.py", line 135, in run_async
    asyncio.run(main, debug=debug)
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/runners.py", line 194, in run
    return runner.run(main)
           ^^^^^^^^^^^^^^^^
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/base_events.py", line 687, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File "/nix/store/m2l2bnrdfj14aymr82ia1jn45rxvyg6f-cockpit-328/lib/python3.12/site-packages/cockpit/bridge.py", line 166, in run
    await router.communicate()
  File "/nix/store/m2l2bnrdfj14aymr82ia1jn45rxvyg6f-cockpit-328/lib/python3.12/site-packages/cockpit/router.py", line 258, in communicate
    await self._communication_done
  File "/nix/store/m2l2bnrdfj14aymr82ia1jn45rxvyg6f-cockpit-328/lib/python3.12/site-packages/cockpit/protocol.py", line 192, in data_received
    result = self.consume_one_frame(self.buffer)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m2l2bnrdfj14aymr82ia1jn45rxvyg6f-cockpit-328/lib/python3.12/site-packages/cockpit/protocol.py", line 132, in consume_one_frame
    raise CockpitProtocolError("frame size is not an integer") from exc
cockpit.protocol.CockpitProtocolError: frame size is not an integer
```
## Expected behavior

GUI: a password prompt at the top of the screen and Storage, Applications, etc in the side menu.

Terminal: when running cockpit `cockpit-bridge: no option specified`

## Screenshots

![image](https://github.com/user-attachments/assets/eeb815b4-16ca-4dcd-be47-ae5f07be9cb5)

## Additional context

extra context here:
https://discourse.nixos.org/t/cockpit-dashboard-management-interface-package-does-not-work-properly/57403/8

## Metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241210.a0f3e10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source`
```
@lucas-deangelis
---

Note for maintainers: Please tag this issue in your PR.

---

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367053
