From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urh: linux crash on hackrf enumeration
Date: Tue, 10 Jun 2025 11:08:28 +0000
Message-ID: <415548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415548
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When trying to enumerate hackrf devices the app crashes:

```
                Stack trace of thread 20499:
                #0  0x00007fb2b1d78a5d __strlen_avx2 (libc.so.6 + 0x178a5d)
                #1  0x00007fb2583893dd _ZL56__pyx_pw_3urh_3dev_6native_3lib_6hackrf_5get_device_listP7_objectS0_ (hackrf.cpython-312-x86_64-linux-gnu.so + 0x263dd)
                #2  0x00007fb2b23ffaff _PyEval_EvalFrameDefault (libpython3.12.so.1.0 + 0x3ffaff)
                #3  0x00007fb2b22b1ccb method_vectorcall (libpython3.12.so.1.0 + 0x2b1ccb)
                #4  0x00007fb2a3a3e1c3 _ZNK8PyQtSlot4callEP7_objectS1_ (QtCore.abi3.so + 0x23e1c3)
                #5  0x00007fb2a3a3e690 _ZNK8PyQtSlot6invokeEPPvP7_objectS0_b (QtCore.abi3.so + 0x23e690)
                #6  0x00007fb2a3a3e86c _ZNK8PyQtSlot6invokeEPPvP7_objectS0_ (QtCore.abi3.so + 0x23e86c)
                #7  0x00007fb2a3a415f8 _ZL18qt_metacall_workerP17_sipSimpleWrapperP11_typeobjectP11_sipTypeDefN11QMetaObject4CallEiPPv (QtCore.abi3.so + 0x2415f8)
                #8  0x00007fb29f60e975 _ZN10sipQWidget11qt_metacallEN11QMetaObject4CallEiPPv (QtWidgets.abi3.so + 0x40e975)
                #9  0x00007fb2a3534a75 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x334a75)
                #10 0x00007fb29ec6ace2 _ZN15QAbstractButton7clickedEb (libQt5Widgets.so.5 + 0x26ace2)
                #11 0x00007fb29ec6afda _ZN22QAbstractButtonPrivate11emitClickedEv (libQt5Widgets.so.5 + 0x26afda)
                #12 0x00007fb29ec6c925 _ZN22QAbstractButtonPrivate5clickEv (libQt5Widgets.so.5 + 0x26c925)
                #13 0x00007fb29ec6cb74 _ZN15QAbstractButton17mouseReleaseEventEP11QMouseEvent (libQt5Widgets.so.5 + 0x26cb74)
                #14 0x00007fb29ed6eb8a _ZN11QToolButton17mouseReleaseEventEP11QMouseEvent (libQt5Widgets.so.5 + 0x36eb8a)
                #15 0x00007fb29f39949b _ZN14sipQToolButton17mouseReleaseEventEP11QMouseEvent (QtWidgets.abi3.so + 0x19949b)
                #16 0x00007fb29ebb4b98 _ZN7QWidget5eventEP6QEvent (libQt5Widgets.so.5 + 0x1b4b98)
                #17 0x00007fb29f39a0fb _ZN14sipQToolButton5eventEP6QEvent (QtWidgets.abi3.so + 0x19a0fb)
                #18 0x00007fb29eb714ce _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x1714ce)
                #19 0x00007fb29eb79899 _ZN12QApplication6notifyEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x179899)
                #20 0x00007fb29f5cf03e _ZN15sipQApplication6notifyEP7QObjectP6QEvent (QtWidgets.abi3.so + 0x3cf03e)
...
```

It doesn't seem like an issue of cpu capabilities: avx2 is in my cpuinfo flags.
But also it doesn't seem to be a straight-up app bug - the capture succeeds on MacOS with the same device.

### Steps to reproduce

run urh, enumerate hackrf devices.

### Expected behaviour

no crash

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.9-100.fc39.x86_64, Fedora Linux, 39 (KDE Plasma), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(viraptor): `"home-manager-22.05.tar.gz, nixos-master, nixpkgs-23.05"`
 - nixpkgs: `/nix/store/3xvf5sw58mjcvw52pybh9fsw5szisn4p-nixpkgs-25.05/nixpkgs`


### Notify maintainers

@fpletz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415548
