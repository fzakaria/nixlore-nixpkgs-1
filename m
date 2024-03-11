From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: fix qt.qpa.plugin wayland issue
Date: Mon, 11 Mar 2024 13:21:15 +0000
Message-ID: <294935.c1988428888@nixpkgs.nixlore.dev>
In-Reply-To: <294935@nixpkgs.nixlore.dev>
References: <294935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294935#issuecomment-1988428888
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx for the fast fix, though unfortunately not sufficient yet. At least for me, it shows the following popup before exiting:
![image](https://github.com/NixOS/nixpkgs/assets/89387771/ac9c1686-c8a7-402f-ab82-2182209d157f)
`--wait` just makes it do nothing and `--windowed` opens this (icons are too big cause of HiDPI scaling):
![image](https://github.com/NixOS/nixpkgs/assets/89387771/bdf3cd4c-e530-44fa-93c9-a23f69750d15)
Also tried `v1.4.13` without luck. On `v1.5.0` it prints the following:
```
QApplication: invalid style override 'adwaita-dark' passed, ignoring it.
        Available styles: Windows, Fusion
Info: Single instance application ID: Syncthing Tray-Martchus-1000
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "stateChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMState
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "connectivityChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMConnectivityState
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "deviceTypeChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMDeviceType
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "meteredChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMMetered
```
