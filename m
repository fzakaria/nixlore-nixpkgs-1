From: "p0358" <p0358@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free fails to launch
Date: Fri, 25 Apr 2025 02:40:52 +0000
Message-ID: <306602.c2829251299@nixpkgs.nixlore.dev>
In-Reply-To: <306602@nixpkgs.nixlore.dev>
References: <306602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306602#issuecomment-2829251299
X-GitHub-Login: p0358
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I chip in here to say I got the same errors on Arch if I tried to make IDA use system-provided Qt5 libraries. If I let it use the system Qt5 with `LD_LIBRARY_PATH=/usr/lib`, it will end up with `undefined symbol: _ZTIN2QT7QObjectE, version Qt_5`. If I instead only change `qt.conf` to have `Prefix = /usr/lib/qt` instead of `Prefix = .`, then I'd get the original `qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.` error.

The solution is to just let the IDA use the Qt libraries it was bundled with, then it works. They probably use some older version of Qt that's ABI-incompatible with the newer ones on the system...

EDIT: https://hex-rays.com/blog/ida-qt-under-the-hood

> It is necessary to build the Qt environment, because IDA is shipped with a custom version of Qt which wraps its classes inside the QT namespace
