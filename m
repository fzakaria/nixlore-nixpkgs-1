From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple64: init at 2024.09.1; simple64-netplay-server: init at 2024.06.1
Date: Thu, 04 Apr 2024 15:16:18 +0000
Message-ID: <301287.c2037491586@nixpkgs.nixlore.dev>
In-Reply-To: <301287@nixpkgs.nixlore.dev>
References: <301287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301287#issuecomment-2037491586
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't know why, but soft-resetting a ROM seems to crash the app for me. (I'm trying to figure out how to apply cheats from the cheat menu, not sure if this is the right way)

I can confirm the same behavior for me.

```
UNKNOWN RSP SU COMMAND 24
QSocketNotifier: Socket notifiers cannot be enabled or disabled from another thread
QCoreApplication::postEvent: Unexpected null receiver
Segmentation fault (core dumped)
```

EDIT: Flatpak returns this and doesn't segfault, but does close.

```
UNKNOWN RSP SU COMMAND 24
QObject::killTimer: Timers cannot be stopped from another thread
QObject::~QObject: Timers cannot be stopped from another thread
```

EDIT AGAIN: Upstream ticket: https://github.com/simple64/simple64/issues/403
