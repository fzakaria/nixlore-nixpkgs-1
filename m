From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin (Plasma 6) cannot compress files using context menu
Date: Fri, 03 May 2024 03:46:23 +0000
Message-ID: <308540.c2092071750@nixpkgs.nixlore.dev>
In-Reply-To: <308540@nixpkgs.nixlore.dev>
References: <308540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308540#issuecomment-2092071750
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem on my system with Plasma 6, and I already have `ark` in `environment.systemPackages`.  From the logs it seems like Dolphin tries to load a Qt 5 plugin (not sure whether that's the right term) and fails.  I set `QT_PLUGIN_PATH` and it worked:

```
QT_PLUGIN_PATH=/run/current-system/sw/lib/qt-6/plugins/ dolphin
```
