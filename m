From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: upower-1.90.4 (from master branch after staging was merged #348827)
Date: Thu, 31 Oct 2024 07:52:46 +0000
Message-ID: <352556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352556
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build from master branch

### Build log
```
error: builder for '/nix/store/64yi8y17a3xksjzzcz9nzbrxckvpz56z-upower-1.90.4.drv' failed with exit code 1;
       last 25 log lines:
       > 57/68 Tests.test_bluetooth_mouse_reconnect                               OK              9.01s
       > 58/68 Tests.test_headset_wireless_status                                 OK              6.37s
       > 59/68 Tests.test_unknown_battery_status_no_ac                            OK              4.04s
       > 60/68 Tests.test_virtual_unparented_device                               OK              4.07s
       > 61/68 Tests.test_vendor_strings                                          OK              4.31s
       > 62/68 Tests.test_usb_joypad                                              OK              4.45s
       > 63/68 Tests.test_wacom_dongle                                            OK              4.13s
       > 64/68 Tests.test_hidpp_touchpad                                          OK              8.90s
       > 65/68 Tests.test_macbook_uevent                                          OK              8.46s
       > 66/68 Tests.test_prevent_sleep_until_critical_action_is_executed         OK             23.06s
       > 67/68 Tests.test_critical_action_is_taken_repeatedly                     OK             45.73s
       > 68/68 Tests.test_battery_state_guessing                                  OK             71.88s
       >
       > Summary of Failures:
       >
       > 12/68 Tests.test_bluetooth_hidpp_mouse                           FAIL            3.12s   exit status 1
       >
       > Ok:                 67
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            0
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/64yi8y17a3xksjzzcz9nzbrxckvpz56z-upower-1.90.4.drv'.
error: 1 dependencies of derivation '/nix/store/qghn64sfln3ssibg03dmww0hm2zqlw8x-power-profiles-daemon-0.23.drv' failed to build
```
```
stderr:
E
======================================================================
ERROR: test_bluetooth_hidpp_mouse (__main__.Tests.test_bluetooth_hidpp_mouse)
Logitech Bluetooth LE mouse with HID++ kernel support
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/build/../src/linux/integration-test.py", line 2337, in test_bluetooth_hidpp_mouse
    self.assertEqual(self.get_dbus_dev_property(bat0_up, 'Model'), alias)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/build/../src/linux/integration-test.py", line 273, in get_dbus_dev_property
    return self.dbus.call_sync(UP, device,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: Object does not exist at path “/org/freedesktop/UPower/devices/mouse_dev_11_22_33_44_AA_BB” (19)

----------------------------------------------------------------------
Ran 1 test in 2.153s

FAILED (errors=1)
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@vcunat

### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11.20241031.ca6305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `""`
 - nixpkgs: `/nix/store/rv1na2yjsird2710l1m3smyb7sn5212d-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352556
