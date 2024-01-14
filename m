From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qmltermwidget: Fetch patch to Lomiri's patch series
Date: Sun, 14 Jan 2024 22:56:56 +0000
Message-ID: <275475.c1891101088@nixpkgs.nixlore.dev>
In-Reply-To: <275475@nixpkgs.nixlore.dev>
References: <275475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275475#issuecomment-1891101088
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it sets the owner on every call -- seems ideally that would happen just once when the instance is created.

AFAIU, it *does* only set it once. `colorschememanager_provider` is used as a callback for `qmlRegisterSingletonType` to setup a singleton instance of a type for the QML side to use. The expectation is normally that this callback returns a unique object, which will then be managed by the QML engine & free'd on shutdown. But since this re-uses [a global object automagically created by Qt on startup](https://github.com/gber/qmltermwidget/blob/ffc6b2b2a20ca785f93300eca93c25c4b74ece17/lib/ColorScheme.cpp#L691C1-L695) it must be marked as C++-owned so the QML engine doesn't try to free an object that it doesn't own.

I'm not sure how concurrent R/W access is gated, or if that's even necessary, and my patch doesn't really affect that AFAICT. It's just about marking object lifetime & responsibilities, which are currently wrong & cause a SIGABRT with `free(): invalid pointer` on shutdown.
