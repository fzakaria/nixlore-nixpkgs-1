From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasmashell needs long to start (Plasma6)
Date: Sat, 09 Mar 2024 23:57:54 +0000
Message-ID: <294595.c1987015413@nixpkgs.nixlore.dev>
In-Reply-To: <294595@nixpkgs.nixlore.dev>
References: <294595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294595#issuecomment-1987015413
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Long start may be due to configs remaining from Plasma 5. They can refer no longer existing applets and etc slowing down the start.

This was my guess too. I created a new user with a new home direcotry -> same issue.



> Check `journalctl --user --unit plasma-plasmashell`, is there any information there?

output is from X11:
```
Mär 10 00:55:09 Ni systemd[3256]: Starting KDE Plasma Workspace...
Mär 10 00:55:10 Ni plasmashell[3380]: kf.svg: Could not locate KSvg image set "lightly-plasma-git" in "plasma/desktoptheme/" using search path QList("/home/sven/.local/>
Mär 10 00:55:10 Ni plasmashell[3380]: kf.plasma.core: Could not locate plasma theme "lightly-plasma-git" in plasma/desktoptheme/ using search path QList("/home/sven/.lo>
Mär 10 00:55:10 Ni plasmashell[3380]: kf.svg: Could not locate KSvg image set "lightly-plasma-git" in "plasma/desktoptheme/" using search path QList("/home/sven/.local/>
Mär 10 00:55:10 Ni plasmashell[3380]: kf.plasma.core: Could not locate plasma theme "lightly-plasma-git" in plasma/desktoptheme/ using search path QList("/home/sven/.lo>
Mär 10 00:55:10 Ni systemd[3256]: Started KDE Plasma Workspace.
Mär 10 00:55:10 Ni plasmashell[3380]: kde.plasmashell: Aborting shell load: The activity manager daemon (kactivitymanagerd) is not running.
Mär 10 00:55:10 Ni plasmashell[3380]: kde.plasmashell: If this Plasma has been installed into a custom prefix, verify that its D-Bus services dir is known to the system>
Mär 10 00:55:10 Ni plasmashell[3380]: kde.plasmashell: Aborting shell load: The activity manager daemon (kactivitymanagerd) is not running.
Mär 10 00:55:10 Ni plasmashell[3380]: kde.plasmashell: If this Plasma has been installed into a custom prefix, verify that its D-Bus services dir is known to the system>
Mär 10 00:55:11 Ni plasmashell[3380]: kf.plasma.quick: Applet preload policy set to 1
Mär 10 00:55:11 Ni plasmashell[3380]: file:///nix/store/nfg1lxspdp52g3srn5hvmg6a1n63rpyc-plasma-desktop-6.0.0/share/plasma/plasmoids/org.kde.desktopcontainment/contents>
Mär 10 00:55:11 Ni plasmashell[3380]: file:///nix/store/nfg1lxspdp52g3srn5hvmg6a1n63rpyc-plasma-desktop-6.0.0/share/plasma/plasmoids/org.kde.desktopcontainment/contents>
Mär 10 00:55:12 Ni plasmashell[3380]: file:///nix/store/7brazl8m0rhc8yacpw98flwaxs5g12qz-plasma-workspace-6.0.0/share/plasma/plasmoids/org.kde.plasma.private.systemtray>
Mär 10 00:55:12 Ni plasmashell[3380]: file:///nix/store/7brazl8m0rhc8yacpw98flwaxs5g12qz-plasma-workspace-6.0.0/share/plasma/plasmoids/org.kde.plasma.private.systemtray>
Mär 10 00:55:12 Ni plasmashell[3380]: qt.qml.typeresolution.cycle: Cyclic dependency detected between "file:///nix/store/7brazl8m0rhc8yacpw98flwaxs5g12qz-plasma-workspa>
Mär 10 00:55:12 Ni plasmashell[3380]: qt.qml.typeresolution.cycle: Cyclic dependency detected between "file:///nix/store/7brazl8m0rhc8yacpw98flwaxs5g12qz-plasma-workspa>
Mär 10 00:55:12 Ni plasmashell[3380]: qml: SystemTray ItemLoader: Invalid state, cannot determine source!
Mär 10 00:55:13 Ni plasmashell[3380]: file:///nix/store/n3qxi7gzhwr4zks19pmppq8c3siwy55l-libksysguard-6.0.0/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/conte>
Mär 10 00:55:13 Ni plasmashell[3380]: file:///nix/store/n3qxi7gzhwr4zks19pmppq8c3siwy55l-libksysguard-6.0.0/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/conte>
Mär 10 00:55:13 Ni plasmashell[3380]: file:///nix/store/n3qxi7gzhwr4zks19pmppq8c3siwy55l-libksysguard-6.0.0/share/ksysguard/sensorfaces/org.kde.ksysguard.piechart/conte>
Mär 10 00:55:13 Ni plasmashell[3380]: qt.qml.typeresolution.cycle: Cyclic dependency detected between "qrc:/qt/qml/org/kde/desktop/private/TextFieldContextMenu.qml" and>
Mär 10 00:55:36 Ni plasmashell[3380]: qt.dbus.integration: Could not connect "org.cups.cupsd.Notifier" to PrinterFinishingsChanged(QString, QString, QString, uint, QStr>
Mär 10 00:55:37 Ni plasmashell[3380]: file:///nix/store/nfg1lxspdp52g3srn5hvmg6a1n63rpyc-plasma-desktop-6.0.0/share/plasma/plasmoids/org.kde.plasma.kicker/contents/ui/m>
Mär 10 00:55:37 Ni plasmashell[3380]: file:///nix/store/nfg1lxspdp52g3srn5hvmg6a1n63rpyc-plasma-desktop-6.0.0/share/plasma/plasmoids/org.kde.plasma.kicker/contents/ui/C>
Mär 10 00:55:37 Ni plasmashell[3380]: kf.plasma.quick: Exposed with no visual parent. Window positioning broken
```
