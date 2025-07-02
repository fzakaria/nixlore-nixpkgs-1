From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] qt6: 6.9.0 -> 6.9.1
Date: Wed, 02 Jul 2025 05:55:00 +0000
Message-ID: <415929.c3026549694@nixpkgs.nixlore.dev>
In-Reply-To: <415929@nixpkgs.nixlore.dev>
References: <415929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415929#issuecomment-3026549694
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `kdePackages.plasma-systemmonitor` blocks the channel (both *-linux).  I assume it needs updating?

```
FAILED: src/page/.rcc/qmlcache/PlasmaSystemMonitorPage_MissingSensorsDialog_qml.cpp /build/plasma-systemmonitor-6.3.5/build/src/page/.rcc/qmlcache/PlasmaSystemMonitorPage_MissingSensorsDialog_qml.cpp 
cd /build/plasma-systemmonitor-6.3.5/build/src/page && /nix/store/29ax4k0a83zhz43lb73cv610d95wdsx1-cmake-3.31.6/bin/cmake -E make_directory /build/plasma-systemmonitor-6.3.5/build/src/page/.rcc/qmlcache && /nix/store/xrp1gz
bzv1q5ybkz3pz9hria4l69bk3v-qtdeclarative-6.9.1/libexec/qmlcachegen --bare --resource-path /qt/qml/org/kde/ksysguard/page/MissingSensorsDialog.qml -I /build/plasma-systemmonitor-6.3.5/build/bin/ -I /nix/store/xrp1gzbzv1q5ybk
z3pz9hria4l69bk3v-qtdeclarative-6.9.1/lib/qt-6/qml -I /nix/store/5g6hnqkm5bxh4h10jihn5lhigwwks4q1-qt5compat-6.9.1/lib/qt-6/qml -i /build/plasma-systemmonitor-6.3.5/build/bin/org/kde/ksysguard/page/qmldir --resource /build/p
lasma-systemmonitor-6.3.5/build/src/page/.qt/rcc/qmake_org_kde_ksysguard_page.qrc --resource /build/p
lasma-systemmonitor-6.3.5/build/src/page/.qt/rcc/PlasmaSystemMonitorPage_raw_qml_0.qrc -o /build/plasma-systemmonitor-6.3.5/build/src/page/.rcc/qmlcache/PlasmaSystemMonitorPage_MissingSensorsDialog_qml.cpp /build/plasma-systemmonitor-6.3.5/src/page/MissingSensorsDialog.qml
```
on Hydra e.g. https://hydra.nixos.org/build/301545847/nixlog/2/tail
