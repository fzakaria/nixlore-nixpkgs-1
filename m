From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Arianna crashes when attempting to open an ebook
Date: Mon, 25 Nov 2024 20:04:14 +0000
Message-ID: <359093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359093
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce the behavior:

1. Launch arianna from terminal or desktop file
2. Click ebook in the library view to open it
3. `Segmentation fault (core dumped)`

## Additional context
```
$ arianna
"Running on http://127.0.0.1:45961/ (Press CTRL+C to quit)"
qrc:/content/ui/main.qml:81: TypeError: Cannot read property 'hideSidebar' of null
search started
qrc:/content/ui/EpubViewerPage.qml:269: TypeError: Cannot read property 'timeInChapter' of undefined
qrc:/content/ui/EpubViewerPage.qml:273: TypeError: Cannot read property 'timeInBook' of undefined
file:///nix/store/kkc2p7dwvg3vhzlgxwi6d9k3zpy9463w-kirigami-6.8.0/lib/qt-6/qml/org/kde/kirigami/PageRow.qml:1098:5: QML RowLayout: StackView has detected conflicting anchors. Transitions may not execute properly.
qml: WEB: 2 Not allowed to load local resource: file:///home/xxxx/math-books/appliedlinearalgebraandoptimizationusingmatlab.epub 1
qml: WEB: 2 Uncaught ReferenceError: setStyle is not defined 1
Received signal 11 SEGV_MAPERR 000000000020
#0 0x7f9ab67618d5 base::debug::CollectStackTrace()
#1 0x7f9ab674a456 base::debug::StackTrace::StackTrace()
#2 0x7f9ab6761de9 base::debug::(anonymous namespace)::StackDumpSignalHandler()
#3 0x7f9aae647620 (/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/lib/libc.so.6+0x4061f)
#4 0x7f9aaf491244 QHttpHeaders::QHttpHeaders()
#5 0x7f9abf4285f6 QHttpServerResponder::sendResponse()
#6 0x000000429319 QtPrivate::QCallableObject<>::impl()
#7 0x7f9abf42c0cb QHttpServerRouterRule::exec()
#8 0x7f9abf429c6a QHttpServerRouter::handleRequest()
#9 0x7f9abf42154a QHttpServerHttp1ProtocolHandler::handleReadyRead()
#10 0x7f9aaedf961b doActivate<>()
#11 0x7f9aaf4d6827 QAbstractSocketPrivate::canReadNotification()
#12 0x7f9aaf4df519 QReadNotifier::event()
#13 0x7f9abeba0749 QApplicationPrivate::notify_helper()
#14 0x7f9aaed96948 QCoreApplication::notifyInternal2()
#15 0x7f9aaf076194 socketNotifierSourceDispatch()
#16 0x7f9aadca7571 g_main_context_dispatch_unlocked
#17 0x7f9aadca96b0 g_main_context_iterate_unlocked.isra.0
#18 0x7f9aadca9e9c g_main_context_iteration
#19 0x7f9aaf074f30 QEventDispatcherGlib::processEvents()
#20 0x7f9aaeda39fa QEventLoop::exec()
#21 0x7f9aaed9f166 QCoreApplication::exec()
#22 0x000000415991 main
#23 0x7f9aae63127e __libc_start_call_main
#24 0x7f9aae631339 __libc_start_main_alias_2
#25 0x000000416105 _start
  r8: 0000000000000000  r9: 0000000000000000 r10: 0000000000000000 r11: 0000000000000000
 r12: 0000000006aa2d60 r13: 00007fffbc5461a0 r14: 0000000005b70828 r15: 00007fffbc546378
  di: 00007fffbc546138  si: 0000000000000020  bp: 00007fffbc546138  bx: 00007fffbc5461e0
  dx: 0000000000000000  ax: 0000000000000000  cx: 0000000000000000  sp: 00007fffbc546128
  ip: 00007f9aaf491244 efl: 0000000000010246 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 0000000000000020
[end of stack trace]
Segmentation fault (core dumped)
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/xxx/.config/nix/nix.conf:/nix/store/yl21ai9izy3yvv2gdfb7yamn6mn76gll-plasma-workspace-6.2.3/etc/xdg/nix/nix.conf:/nix/store/ya7vhc1j80aq3vn643k2sq4i7c2vsqr1-kglobalacceld-6.2.3/etc/xdg/nix/nix.conf:/nix/store/pdgsrs8i0crldkl8n2cp9jx3h06rcnzc-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/xxx/.config/kdedefaults/nix/nix.conf:/nix/store/yl21ai9izy3yvv2gdfb7yamn6mn76gll-plasma-workspace-6.2.3/etc/xdg/nix/nix.conf:/nix/store/ya7vhc1j80aq3vn643k2sq4i7c2vsqr1-kglobalacceld-6.2.3/etc/xdg/nix/nix.conf:/nix/store/pdgsrs8i0crldkl8n2cp9jx3h06rcnzc-baloo-6.8.0/etc/xdg/nix/nix.conf:/nix/store/yl21ai9izy3yvv2gdfb7yamn6mn76gll-plasma-workspace-6.2.3/etc/xdg/nix/nix.conf:/nix/store/ya7vhc1j80aq3vn643k2sq4i7c2vsqr1-kglobalacceld-6.2.3/etc/xdg/nix/nix.conf:/nix/store/pdgsrs8i0crldkl8n2cp9jx3h06rcnzc-baloo-6.8.0/etc/xdg/nix/nix.conf:/home/xxx/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/xxx/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/xxx/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/xxx/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/fxd5sw0bdnffmv4cvpj1rl6kvpz93xqq-lix-2.91.1/share`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source
```
## Notify maintainers

@Thra11

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359093
