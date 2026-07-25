From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Sat, 25 Jul 2026 09:10:38 +0000
Message-ID: <410814.c5077918916@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-5077918916
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `ultimate-doom-builder`: #545543

Worth a note since it was not a straight removal: `gtk2` was covering for a missing `libxfixes`.

`libBuilderNative.so` calls `XFixesShowCursor`/`XFixesHideCursor` but is linked with only `-lX11 -ldl`, so both symbols are undefined in the shipped library. They resolve today only because Mono dlopens `libgtk-x11-2.0.so.0` from `X11DesktopColors` (to read desktop theme colors), which pulls `libXfixes.so.3` into the process. Dropping `gtk2-x11` alone also breaks the build, because `RawMouse.cpp` was getting `X11/extensions/Xfixes.h` through gtk2's propagated inputs. Linking `libxfixes` directly fixes both.

Losing GTK is harmless here: Mono prints `Gtk not found (missing LD_LIBRARY_PATH to libgtk-x11-2.0.so.0?), using built-in colorscheme` and Windows Forms falls back to its built-in color scheme.

> `subtitleedit`: Has a significant 5.0 rewrite in Avalonia UI, Me personally suspects this package was involved due to Mono's `System.Windows.Forms` support would like to use GTK2.

@ShadowRZ that matches what I found: `System.Windows.Forms.dll` P/Invokes `gtk_init_check`/`gtk_rc_get_style` from `X11DesktopColors`, and handles the library being missing. So for Mono/WinForms packages the GTK2 reference is usually just theme-color integration and can be dropped, but it is worth checking whether anything else in the package was silently relying on gtk2's transitive X11 libraries first.

Disclosure per the automation/AI policy: investigated and written with Claude Code (claude-opus-5), reviewed by me before posting.
