From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter package (or build) not linked to libgl properly
Date: Tue, 13 Aug 2024 16:37:40 +0000
Message-ID: <334430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334430
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to run a flutter app on NixOS (target), either the `flutter` package or the flutter build is not linked to libgl properly.

### Steps To Reproduce

This happens with any flutter project. Create one with `flutter create example`, `cd example` and then run `flutter run -d linux`.

When using `flutter run`, the app does not run on Linux. I get the following errors/warnings:

```
❯ LIBGL_DEBUG=1 flutter run
Launching lib/main.dart on Linux in debug mode...
Building Linux application...                                           
✓ Built build/linux/x64/debug/bundle/app

(app:195853): Gdk-CRITICAL **: 17:56:32.369: gdk_gl_context_make_current: assertion 'GDK_IS_GL_CONTEXT (context)' failed

** (app:195853): WARNING **: 17:56:32.369: Failed to initialize GLArea: No GL implementation is available
```

An empty window shows, containing the text "No GL implementation is available". As soon as I move the mouse cursor over the app, these errors appear in the terminal as well:

```
** (app:195853): CRITICAL **: 17:56:33.618: void fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion 'FL_IS_KEYBOARD_MANAGER(self)' failed

** (app:195853): CRITICAL **: 17:56:33.625: void fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion 'FL_IS_KEYBOARD_MANAGER(self)' failed

** (app:195853): CRITICAL **: 17:56:33.632: void fl_keyboard_manager_sync_modifier_if_needed(FlKeyboardManager *, guint, double): assertion 'FL_IS_KEYBOARD_MANAGER(self)' failed

...
```

Note that `LIBGL_DEBUG=1` does not add any logs, which means that either nixpkgs `flutter` is not linked to `libgl` properly,  or that the flutter build is not.

Here is my `flake.nix`: https://pastebin.com/UydGT3ER  (it needs some clean up, some packages were included to try to get to run the application correctly). In this `flake.nix` I am using `flutter323`; the same happens with regular `flutter` too.

### Expected behavior

It should be possible to run the app on the linux target successfully.

### Notify maintainers

@RossComputerGuy @FlafyDev 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240731.9f918d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334430
