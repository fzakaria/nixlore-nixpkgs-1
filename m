From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: WebApp crashes whole app
Date: Tue, 19 Aug 2025 01:51:54 +0000
Message-ID: <424868.c3198951949@nixpkgs.nixlore.dev>
In-Reply-To: <424868@nixpkgs.nixlore.dev>
References: <424868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424868#issuecomment-3198951949
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, I confirmed, that bug happens in unstable.telegram-desktop

```sh
(.Telegram-wrapped:2368053): Gdk-CRITICAL **: 04:40:34.971: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed

(.Telegram-wrapped:2368053): Gdk-CRITICAL **: 04:40:35.009: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed

(.Telegram-wrapped:2368053): Gdk-CRITICAL **: 04:40:35.375: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed

(.Telegram-wrapped:2368053): Gdk-CRITICAL **: 04:40:35.376: gdk_monitor_get_workarea: assertion 'GDK_IS_MONITOR (monitor)' failed
Gdk-Message: 04:40:49.718: Error reading events from display: Broken pipe
Gdk-Message: 04:40:49.719: Error flushing display: Connection reset by peer
Segmentation fault (core dumped)
```

and it also fixes with `GDK_GL=disable Telegram` on my system (KDE Wayland)
so I renaming issue title
