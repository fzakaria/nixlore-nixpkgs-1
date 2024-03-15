From: "drownbes" <drownbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shotcut 24.02.29 from unstable cannot start
Date: Fri, 15 Mar 2024 15:06:00 +0000
Message-ID: <296172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296172
X-GitHub-Login: drownbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Shotcut cannot start

### Steps To Reproduce
Steps to reproduce the behavior:
1.  `nix run nixpkgs/nixos-unstable#shotcut`
2.  Get error message
```
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, minimalegl, linuxfb, minimal, xcb, vnc, offscreen, vkkhrdisplay.

[1]    18105 abort (core dumped)  nix run nixpkgs/nixos-unstable#shotcut
```
### Expected behavior
Shotcut works

### Notify maintainers
@goibhniu
@woffs
@peti

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.80, NixOS, 23.11 (Tapir), 23.11.20240314.878ef7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Running with QT_DEBUG_PLUGINS=1
```
qt.core.plugin.factoryloader: checking directory path "/nix/store/zx5crfkkpkb2dfnzgf45nkfsnfaqpy7p-qtmultimedia-6.6.2/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/nix/store/5nicw0k7k9ni7kqmn1c16725y9nbbhng-qtquick3d-6.6.2/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/nix/store/vpxj6r6ihbb4wrb5jhwld1xc4msfhbl1-qtsvg-6.6.2/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/nix/store/1px0znwxy5halz2sklb2x369i3mzln2k-qttools-6.6.2/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/nix/store/pjrzj2pkzgaghw7id8wi54i41gazh1gi-qtdeclarative-6.6.2/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: looking at "/nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqeglfs.so"
qt.core.plugin.loader: Found metadata in lib /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqeglfs.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "eglfs"
        ]
    },
    "archlevel": 1,
    "className": "QEglFSIntegrationPlugin",
    "debug": false,
    "version": 394752
}


qt.core.plugin.factoryloader: Got keys from plugin meta data QList("eglfs")
qt.core.plugin.factoryloader: looking at "/nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqminimalegl.so"
qt.core.plugin.loader: Found metadata in lib /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqminimalegl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimalegl"
        ]
    },
    "archlevel": 1,
    "className": "QMinimalEglIntegrationPlugin",
    "debug": false,
    "version": 394752
}


qt.core.plugin.factoryloader: Got keys from plugin meta data QList("minimalegl")
qt.core.plugin.factoryloader: looking at "/nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqlinuxfb.so"
qt.core.plugin.loader: Found metadata in lib /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqlinuxfb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "linuxfb"
        ]
    },
    "archlevel": 1,
    "className": "QLinuxFbIntegrationPlugin",
    "debug": false,
    "version": 394752
}


qt.core.plugin.factoryloader: Got keys from plugin meta data QList("linuxfb")
qt.core.plugin.factoryloader: looking at "/nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqminimal.so"
qt.core.plugin.loader: Found metadata in lib /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqminimal.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimal"
        ]
    },
    "archlevel": 1,
    "className": "QMinimalIntegrationPlugin",
    "debug": false,
    "version": 394752
}


qt.core.plugin.factoryloader: Got keys from plugin meta data QList("minimal")
qt.core.plugin.factoryloader: looking at "/nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqxcb.so"
qt.core.plugin.loader: Found metadata in lib /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "archlevel": 1,
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 394752
}


qt.core.plugin.factoryloader: Got keys from plugin meta data QList("xcb")
qt.core.plugin.factoryloader: looking at "/nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqvnc.so"
qt.core.plugin.loader: Found metadata in lib /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqvnc.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "vnc"
        ]
    },
    "archlevel": 1,
    "className": "QVncIntegrationPlugin",
    "debug": false,
    "version": 394752
}


qt.core.plugin.factoryloader: Got keys from plugin meta data QList("vnc")
qt.core.plugin.factoryloader: looking at "/nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqoffscreen.so"
qt.core.plugin.loader: Found metadata in lib /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqoffscreen.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "offscreen"
        ]
    },
    "archlevel": 1,
    "className": "QOffscreenIntegrationPlugin",
    "debug": false,
    "version": 394752
}


qt.core.plugin.factoryloader: Got keys from plugin meta data QList("offscreen")
qt.core.plugin.factoryloader: looking at "/nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqvkkhrdisplay.so"
qt.core.plugin.loader: Found metadata in lib /nix/store/vcg2izx98281pckvs280h5hhhy61kf6n-qtbase-6.6.2/lib/qt-6/plugins/platforms/libqvkkhrdisplay.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "vkkhrdisplay"
        ]
    },
    "archlevel": 1,
    "className": "QVkKhrDisplayIntegrationPlugin",
    "debug": false,
    "version": 394752
}


qt.core.plugin.factoryloader: Got keys from plugin meta data QList("vkkhrdisplay")
qt.core.plugin.factoryloader: checking directory path "/run/wrappers/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/home/drownbes/.nix-profile/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/nix/profile/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/home/drownbes/.local/state/nix/profile/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/etc/profiles/per-user/drownbes/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/nix/var/nix/profiles/default/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/run/current-system/sw/lib/qt-6/plugins/platforms" ...
qt.core.plugin.factoryloader: checking directory path "/nix/store/7g188w85lqfdlsvd682p2bhhgmgsv2iz-shotcut-24.02.29/bin/platforms" ...
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, minimalegl, linuxfb, minimal, xcb, vnc, offscreen, vkkhrdisplay.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296172
