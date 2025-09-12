From: "miguelpduarte" <miguelpduarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: crash when displaying Unicode characters
Date: Fri, 12 Sep 2025 21:46:07 +0000
Message-ID: <384729.c3286938555@nixpkgs.nixlore.dev>
In-Reply-To: <384729@nixpkgs.nixlore.dev>
References: <384729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384729#issuecomment-3286938555
X-GitHub-Login: miguelpduarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah it seems that I opened the issue in upstream before finding this: https://github.com/wezterm/wezterm/issues/7225

The issue persists in nixpkgs at the moment for both `25.05` and `unstable` (respective `wezterm` versions of `0-unstable-2025-05-18` and `0-unstable-2025-07-30` at the moment).

I can reproduce it simply with `wezterm --skip-config ls-fonts --codepoints=e6b8`:
```
$ wezterm --skip-config ls-fonts --codepoints=e6b8
23:44:25.466  WARN   wezterm_font > No fonts contain glyphs for these codepoints: \u{e6b8}.
Placeholder glyphs are being displayed instead.
You may wish to install additional fonts, or adjust your
configuration so that it can find them.
https://wezterm.org/config/fonts.html has more information about configuring fonts.
Set warn_about_missing_glyphs=false to suppress this message.
2025-09-12 23:44:25.470 wezterm-gui[94438:40504605] *** Assertion failure in +[UNUserNotificationCenter currentNotificationCenter], UNUserNotificationCenter.m:63
*** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'bundleProxyForCurrentProcess is nil: mainBundle.bundleURL file:///run/current-system/sw/bin/'
*** First throw call stack:
(
        0   CoreFoundation                      0x0000000185a032ec __exceptionPreprocess + 176
        1   libobjc.A.dylib                     0x00000001854ea788 objc_exception_throw + 60
        2   Foundation                          0x0000000186b7642c -[NSCalendarDate initWithCoder:] + 0
        3   UserNotifications                   0x00000001923294a8 __53+[UNUserNotificationCenter currentNotificationCenter]_block_invoke + 680
        4   libdispatch.dylib                   0x00000001856fe3e8 _dispatch_client_callout + 20
        5   libdispatch.dylib                   0x00000001856ffc68 _dispatch_once_callout + 32
        6   UserNotifications                   0x00000001923291fc +[UNUserNotificationCenter currentNotificationCenter] + 156
        7   wezterm-gui                         0x0000000101039ecc _ZN24objc2_user_notifications9generated26__UNUserNotificationCenter24UNUserNotificationCenter25currentNotificationCenter17ha380a727cab003d8E + 152
        8   wezterm-gui                         0x0000000101033774 _ZN3std4sync6poison4once4Once9call_once28_$u7b$$u7b$closure$u7d$$u7d$17hb7a01a782c48a112E + 36
        9   wezterm-gui                         0x0000000101a1cf94 _ZN3std3sys4sync4once5queue4Once4call17hc943644637f7306eE + 252
        10  wezterm-gui                         0x0000000101033200 _ZN3std4sync6poison4once4Once9call_once28_$u7b$$u7b$closure$u7d$$u7d$17h1eed062db3d42383E + 1184
        11  wezterm-gui                         0x0000000101a1cf94 _ZN3std3sys4sync4once5queue4Once4call17hc943644637f7306eE + 252
        12  wezterm-gui                         0x0000000101034190 _ZN26wezterm_toast_notification5macos10show_notif17h4f6ce3a31b5368acE + 984
        13  wezterm-gui                         0x0000000101034bb4 _ZN26wezterm_toast_notification4show17h0b4dc6cb9ce0e3bbE + 24
        14  wezterm-gui                         0x0000000100dbfd44 _ZN12wezterm_font19FallbackResolveInfo7process17h309530c8e109cb83E + 4576
        15  wezterm-gui                         0x0000000100e0af9c _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hf16bfc0d2fff7e99E + 188
        16  wezterm-gui                         0x0000000100e0bfb4 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he84f101909f8719fE + 140
        17  wezterm-gui                         0x000000010196b784 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h42c5d8ed48c53b5aE + 52
        18  libsystem_pthread.dylib             0x00000001858aef94 _pthread_start + 136
        19  libsystem_pthread.dylib             0x00000001858a9d34 thread_start + 8
)
libc++abi: terminating due to uncaught exception of type NSException
zsh: abort      wezterm --skip-config ls-fonts --codepoints=e6b8
```
