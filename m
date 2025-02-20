From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustdesk-flutter: Cannot load libcuda.so.1
Date: Thu, 20 Feb 2025 15:39:05 +0000
Message-ID: <383678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383678
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When connecting to a remote desktop with the default H264 codec, it keeps [waiting for image](https://github.com/rustdesk/rustdesk/issues/5609) indefinitely, unless the user switches codecs.
I assume this issue is caused by the lack of cuda support. When launching `rustdesk-flutter`, the first message is `Cannot load libcuda.so.1`.

### Steps to reproduce

1. `nix run nixpkgs/06754fda8cb17c0037832c33666480db495ca756#rustdesk-flutter`
2. Observe the first line `Cannot load libcuda.so.1`

### Expected behaviour

No `Cannot load libcuda.so.1` error, H264 codec working.

### Screenshots

_No response_

### Relevant log output

```console
Try setting transparent
Cannot load libcuda.so.1
Cannot load libcuda.so.1

(rustdesk:287576): Atk-CRITICAL **: 16:33:05.904: atk_socket_embed: assertion 'plug_id != NULL' failed
flutter: launch args: []
flutter: initializing FFI main
flutter: _appType:main,info1-id:846a86217f824fcd8593c5cb3e39e0fb,info2-name:NixOS,dir:/home/gep
flutter: _globalFFI init
flutter: registerEventHandler callback_query_onlines address book peer
flutter: registerEventHandler load_address_book_peers address book peer
flutter: registerEventHandler callback_query_onlines group peer
flutter: registerEventHandler load_group_peers group peer
flutter: registerEventHandler callback_query_onlines recent peer
flutter: registerEventHandler load_recent_peers recent peer
flutter: registerEventHandler callback_query_onlines fav peer
flutter: registerEventHandler load_fav_peers fav peer
flutter: registerEventHandler callback_query_onlines discovered peer
flutter: registerEventHandler load_lan_peers discovered peer
flutter: _globalFFI init end
flutter: registerEventHandler native_ui native_ui
flutter: registerEventHandler check_software_update_finish check_software_update_finish
flutter: restore lpos: 1050.0/1057.0, offset:0.0/17.0, isMaximized: false, isFullscreen: false
flutter: handled by uni links: false
flutter: [MultiWindowHandler] active window changed: {0}
flutter: [MultiWindowHandler] active window changed: {}
flutter: Saving frame: null: 1050.0/1057.0, offset:0.0/17.0, isMaximized:false, isFullscreen:false
flutter: Start closing RustDesk...

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.270: gtk_window_get_position: assertion 'GTK_IS_WINDOW (window)' failed

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.271: gtk_window_get_size: assertion 'GTK_IS_WINDOW (window)' failed

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.271: gtk_widget_hide: assertion 'GTK_IS_WIDGET (widget)' failed

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.271: gtk_window_move: assertion 'GTK_IS_WINDOW (window)' failed

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.271: gtk_window_resize: assertion 'GTK_IS_WINDOW (window)' failed

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.271: gtk_window_get_position: assertion 'GTK_IS_WINDOW (window)' failed

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.271: gtk_window_get_size: assertion 'GTK_IS_WINDOW (window)' failed

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.271: gtk_widget_hide: assertion 'GTK_IS_WIDGET (widget)' failed

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.271: gtk_window_move: assertion 'GTK_IS_WINDOW (window)' failed

(rustdesk:287576): Gtk-CRITICAL **: 16:33:08.271: gtk_window_resize: assertion 'GTK_IS_WINDOW (window)' failed
```

### Additional context

Encountered this on a NVIDIA Xorg system.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250218.73cf49b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9hv877vmkq1ggw42nqxc16apf0nrspl6-lix-2.91.1/share`
 - nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`

### Notify maintainers

@dasJ @Conni2461 @helsinki-Jo 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383678
