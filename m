From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra attach fails with "NameError: name 'xsync' is not defined"
Date: Tue, 08 Oct 2024 15:07:00 +0000
Message-ID: <347294.c2400114972@nixpkgs.nixlore.dev>
In-Reply-To: <347294@nixpkgs.nixlore.dev>
References: <347294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347294#issuecomment-2400114972
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh, I see. The problem is that Xpra 6.1.2 is broken on Wayland, but its detection for Wayland is broken too, so it sometimes will break even when it has _already_ loaded in X11 mode. The trick is to set `GDK_BACKEND=x11` instead of `WAYLAND_DISPLAY=`.

The commit that breaks Wayland is very confusing though. It looks like it would break indiscriminately. I assume this must've been tested since it was explicitly meant to improve something on Wayland, but I must admit I'm not sure how it could've ever worked. The uses of xsync are still there even when xsync isn't imported!

https://github.com/Xpra-org/xpra/commit/a94c3c6a536bd1f59c03537c295f4210106b4bd6#diff-f81e7014c874ec613e3c5f250a63da79f86f1b7d937086a58fafd82016c7335bR19
