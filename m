From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ida-free fails to launch
Date: Thu, 11 Jul 2024 11:57:17 +0000
Message-ID: <306602.c2222738259@nixpkgs.nixlore.dev>
In-Reply-To: <306602@nixpkgs.nixlore.dev>
References: <306602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306602#issuecomment-2222738259
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the same problem, on NixOS unstable:

```
Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/rdv8is127viw7jd6vfbdrz4zj0s656d5-ida-free-8.4.240320/opt/platforms" ...
Cannot load library /nix/store/gwdppzlzl74561fg1n07516s3wp8na6s-qtwayland-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/libqwayland-generic.so: (/nix/store/gwdppzlzl74561fg1n07516s3wp8na6s-qtwayland-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/../../../../../9wba9diw8b199hfzcv8w99wzma66dzm1-qtbase-5.15.14/lib/libQt5DBus.so.5: undefined symbol: _ZTI7QObject, version Qt_5)
QLibraryPrivate::loadPlugin failed on "/nix/store/gwdppzlzl74561fg1n07516s3wp8na6s-qtwayland-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/libqwayland-generic.so" : "Cannot load library /nix/store/gwdppzlzl74561fg1n07516s3wp8na6s-qtwayland-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/libqwayland-generic.so: (/nix/store/gwdppzlzl74561fg1n07516s3wp8na6s-qtwayland-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/../../../../../9wba9diw8b199hfzcv8w99wzma66dzm1-qtbase-5.15.14/lib/libQt5DBus.so.5: undefined symbol: _ZTI7QObject, version Qt_5)"
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
Cannot load library /nix/store/hjspqdvym6v553582mxp2a3f84p4aqyr-qtbase-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/libqxcb.so: (/nix/store/hjspqdvym6v553582mxp2a3f84p4aqyr-qtbase-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/../../../../../9wba9diw8b199hfzcv8w99wzma66dzm1-qtbase-5.15.14/lib/libQt5DBus.so.5: undefined symbol: _ZTI7QObject, version Qt_5)
QLibraryPrivate::loadPlugin failed on "/nix/store/hjspqdvym6v553582mxp2a3f84p4aqyr-qtbase-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/hjspqdvym6v553582mxp2a3f84p4aqyr-qtbase-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/libqxcb.so: (/nix/store/hjspqdvym6v553582mxp2a3f84p4aqyr-qtbase-5.15.14-bin/lib/qt-5.15.14/plugins/platforms/../../../../../9wba9diw8b199hfzcv8w99wzma66dzm1-qtbase-5.15.14/lib/libQt5DBus.so.5: undefined symbol: _ZTI7QObject, version Qt_5)"
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

[1]    330705 IOT instruction (core dumped)  QT_DEBUG_PLUGINS=1 ida64
```

I am running KDE. Anecdotally I saw these kind of errors on Gnome.
