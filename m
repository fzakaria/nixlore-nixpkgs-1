From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: WebApp crashes whole app
Date: Thu, 25 Sep 2025 18:49:39 +0000
Message-ID: <424868.c3335526255@nixpkgs.nixlore.dev>
In-Reply-To: <424868@nixpkgs.nixlore.dev>
References: <424868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424868#issuecomment-3335526255
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you folks messed multiple bugs up.

If `WEBKIT_DISABLE_DMABUF_RENDERER=1` helps for you, you're encountering a [famous bug in the NVIDIA drivers](https://bugs.webkit.org/show_bug.cgi?id=261874). Nothing using webkitgtk 4.1 will work for you, it's not tdesktop-specific. The linked thread claims this is fixed in NVIDIA drivers 545.

Those playing with `GDK_GL` are encountering a [bug in Qt Wayland Compositor](https://bugreports.qt.io/browse/QTBUG-115063). The workaround was applied upstream up until webkitgtk 2.44 released and [broke](https://github.com/telegramdesktop/tdesktop/issues/28448) it. It was [answered by webkitgtk](https://bugs.webkit.org/show_bug.cgi?id=280239) that working without EGL is not supported and the workaround was [reverted](https://github.com/desktop-app/lib_webview/commit/27382178f9d59119f49d4ce7a6aa872518c7eed6).

The only reliable options on Wayland are:
1. Apply the Qt patch
2. Launch via Xwayland with `QT_QPA_PLATFORM=xcb`
