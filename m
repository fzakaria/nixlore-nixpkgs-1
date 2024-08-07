From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nheko shows blank window
Date: Wed, 07 Aug 2024 15:15:50 +0000
Message-ID: <333009.c2273718012@nixpkgs.nixlore.dev>
In-Reply-To: <333009@nixpkgs.nixlore.dev>
References: <333009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333009#issuecomment-2273718012
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this behavior when `$QT_STYLE_OVERRIDE` is set to `gtk2`, though with a different error message:

```
[2024-08-07 17:08:57.796] [ui] [info] Restoring window size 0x0
[2024-08-07 17:09:25.042] [ui] [info] WebRTC: initialised GStreamer 1.24.3
[2024-08-07 17:09:25.401] [ui] [error] Missing GStreamer elements: pipewiresrc
[2024-08-07 17:09:25.402] [ui] [info] jdenticon plugin not found.
[2024-08-07 17:09:25.546] [qml] [warning] qrc:/resources/qml/Root.qml: module "gtk2" is not installed (qrc:/resources/qml/Root.qml:-1, )
[2024-08-07 17:09:25.559] [ui] [info] starting nheko 0.12.0
[2024-08-07 17:09:25.582] [ui] [info] Unity service available: false
```

If `$QT_STYLE_OVERRIDE` is unset, nheko starts properly.
