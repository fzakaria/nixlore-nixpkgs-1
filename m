From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kvantum qt style breaks plasma6
Date: Mon, 25 Nov 2024 22:00:09 +0000
Message-ID: <359129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359129
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Setting qt-style to kvantum causes plasmashell to fail to start.
End up with a working kwin session, but with black screen and only a cursor. Non-kde applications will start and show up.

From plasma-plasmashell.service log, it looks like plasmashell can't find the kvantum modules.

I can comment out `style = "kvantum";` in my config, and plasma6 starts without issue.

Related to #315246

## Steps To Reproduce

Steps to reproduce the behavior:

1. Set this in nixos config:
```
   services.desktopManager.plasma6.enable = true;
   qt = {
     enable = true;
     platformTheme = "qt5ct";
     style = "kvantum";  # kvantum specifically is what causes the issue
   };
```
2. `startplasma-wayland`
    and notice how you get a black screen with just a cursor

## Expected behavior

KDE Plasma6 desktop starts with a visible desktop plasmashell, and kvantum themes available.

## Additional context

plasma-plasmashell.service log:
```
Nov 24 22:15:01.833140 wombat-pc systemd[1787]: Starting KDE Plasma Workspace...
Nov 24 22:15:01.973481 wombat-pc plasmashell[2247]: kf.svg: The theme "Arc-Dark" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
Nov 24 22:15:01.973940 wombat-pc plasmashell[2247]: kf.svg: The theme "Arc-Dark" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
Nov 24 22:15:01.974240 wombat-pc plasmashell[2247]: kf.plasma.core: The theme "Arc-Dark" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
Nov 24 22:15:01.974949 wombat-pc plasmashell[2247]: kf.plasma.core: The theme "Arc-Dark" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
Nov 24 22:15:01.988239 wombat-pc systemd[1787]: Started KDE Plasma Workspace.
Nov 24 22:15:02.130203 wombat-pc plasmashell[2247]: kf.kirigami.platform: Failed to find a Kirigami platform plugin for style "kvantum"
Nov 24 22:15:02.136513 wombat-pc plasmashell[2247]: kf.svg: The theme "Arc-Dark" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
Nov 24 22:15:02.169119 wombat-pc plasmashell[2247]: kf.plasma.quick: Applet preload policy set to 1
Nov 24 22:15:02.174825 wombat-pc plasmashell[2247]: file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.desktopcontainment/contents/ui/main.qml:178:25: QML FolderViewDropArea (parent or ancestor of QQuickLayoutAttached): Binding loop detected for property "minimumWidth":
                                                    file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.desktopcontainment/contents/ui/main.qml:201:9
Nov 24 22:15:02.188663 wombat-pc plasmashell[2247]: file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.desktopcontainment/contents/ui/FolderViewLayer.qml:232:5: Type FolderView unavailable
Nov 24 22:15:02.188672 wombat-pc plasmashell[2247]: file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.desktopcontainment/contents/ui/FolderView.qml:1200:13: Type Kirigami.InlineMessage unavailable
Nov 24 22:15:02.188677 wombat-pc plasmashell[2247]: file:///nix/store/azbjd21pipfvl5cfh3vz5h5ia241pkzg-kirigami-6.8.0/lib/qt-6/qml/org/kde/kirigami/InlineMessage.qml:63:1: Type KT.InlineMessage unavailable
Nov 24 22:15:02.188681 wombat-pc plasmashell[2247]: qrc:/qt/qml/org/kde/kirigami/templates/InlineMessage.qml: module "kvantum" is not installed
Nov 24 22:15:02.192625 wombat-pc plasmashell[2247]: Toolbox not loading, toolbox package is either invalid or disabled.
Nov 24 22:15:02.192760 wombat-pc plasmashell[2247]: file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.desktopcontainment/contents/ui/main.qml:127: TypeError: Cannot call method 'forceActiveFocus' of null
Nov 24 22:15:02.192769 wombat-pc plasmashell[2247]: file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.desktopcontainment/contents/ui/main.qml:127: TypeError: Cannot call method 'forceActiveFocus' of null
Nov 24 22:15:02.205187 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.205268 wombat-pc plasmashell[2247]: Error loading the wallpaper QList(file:///nix/store/jr3n89s94556siikxg2b16g9qykmw5b6-plasma-workspace-6.2.3/share/plasma/wallpapers/org.kde.slideshow/contents/ui/main.qml:61:5: Type ImageStackView unavailable
                                                            ImageStackView {
                                                            ^, file:///nix/store/jr3n89s94556siikxg2b16g9qykmw5b6-plasma-workspace-6.2.3/share/plasma/wallpapers/org.kde.slideshow/contents/ui/ImageStackView.qml: module "kvantum" is not installed)
Nov 24 22:15:02.205287 wombat-pc plasmashell[2247]: kf.plasma.quick: "file:///nix/store/jr3n89s94556siikxg2b16g9qykmw5b6-plasma-workspace-6.2.3/share/plasma/wallpapers/org.kde.slideshow/contents/ui/main.qml" 
                                                     "Error loading QML file.\n61: Type ImageStackView unavailable\nmodule \"kvantum\" is not installed\n"
Nov 24 22:15:02.523840 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.523908 wombat-pc plasmashell[2247]: kf.plasma.quick: error when loading applet "org.kde.plasma.kickoff" QList("file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.plasma.kickoff/contents/ui/main.qml:174:25: Type FullRepresentation unavailable", "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.plasma.kickoff/contents/ui/FullRepresentation.qml:69:13: Type Header unavailable", "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.plasma.kickoff/contents/ui/Header.qml:73:9: Type KirigamiComponents.AvatarButton unavailable", "qrc:/qt/qml/org/kde/kirigamiaddons/components/AvatarButton.qml: module \"kvantum\" is not installed")
Nov 24 22:15:02.524335 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.524357 wombat-pc plasmashell[2247]: qt.core.qobject.connect: QObject::connect(QObject, ContainmentItem_QML_100): invalid nullptr parameter
Nov 24 22:15:02.544648 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.544740 wombat-pc plasmashell[2247]: kf.plasma.quick: error when loading applet "org.kde.plasma.icontasks" QList("file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.plasma.taskmanager/contents/ui/main.qml:375:9: Type ToolTipDelegate unavailable", "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.plasma.taskmanager/contents/ui/ToolTipDelegate.qml:71:9: Type ToolTipInstance unavailable", "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.plasma.taskmanager/contents/ui/ToolTipInstance.qml:91:13: Type Kirigami.Heading unavailable", "file:///nix/store/azbjd21pipfvl5cfh3vz5h5ia241pkzg-kirigami-6.8.0/lib/qt-6/qml/org/kde/kirigami/Heading.qml: module \"kvantum\" is not installed")
Nov 24 22:15:02.544758 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.544779 wombat-pc plasmashell[2247]: qt.core.qobject.connect: QObject::connect(QObject, ContainmentItem_QML_100): invalid nullptr parameter
Nov 24 22:15:02.551024 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.551064 wombat-pc plasmashell[2247]: kf.plasma.quick: error when loading applet "org.kde.plasma.private.systemtray" QList("file:///nix/store/jr3n89s94556siikxg2b16g9qykmw5b6-plasma-workspace-6.2.3/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/main.qml:308:23: Type ExpandedRepresentation unavailable", "file:///nix/store/jr3n89s94556siikxg2b16g9qykmw5b6-plasma-workspace-6.2.3/share/plasma/plasmoids/org.kde.plasma.private.systemtray/contents/ui/ExpandedRepresentation.qml:66:13: Type Kirigami.Heading unavailable", "file:///nix/store/azbjd21pipfvl5cfh3vz5h5ia241pkzg-kirigami-6.8.0/lib/qt-6/qml/org/kde/kirigami/Heading.qml: module \"kvantum\" is not installed")
Nov 24 22:15:02.551075 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.568142 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.568193 wombat-pc plasmashell[2247]: kf.plasma.quick: error when loading applet "org.kde.plasma.digitalclock" QList("file:///nix/store/jr3n89s94556siikxg2b16g9qykmw5b6-plasma-workspace-6.2.3/share/plasma/plasmoids/org.kde.plasma.digitalclock/contents/ui/main.qml:136:25: Type CalendarView unavailable", "file:///nix/store/jr3n89s94556siikxg2b16g9qykmw5b6-plasma-workspace-6.2.3/share/plasma/plasmoids/org.kde.plasma.digitalclock/contents/ui/CalendarView.qml:109:17: Type Kirigami.Heading unavailable", "file:///nix/store/azbjd21pipfvl5cfh3vz5h5ia241pkzg-kirigami-6.8.0/lib/qt-6/qml/org/kde/kirigami/Heading.qml: module \"kvantum\" is not installed")
Nov 24 22:15:02.568205 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.568216 wombat-pc plasmashell[2247]: qt.core.qobject.connect: QObject::connect(QObject, ContainmentItem_QML_100): invalid nullptr parameter
Nov 24 22:15:02.586830 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.586873 wombat-pc plasmashell[2247]: kf.plasma.quick: error when loading applet "org.kde.plasma.kickoff" QList("file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.plasma.kickoff/contents/ui/main.qml:174:25: Type FullRepresentation unavailable", "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.plasma.kickoff/contents/ui/FullRepresentation.qml:69:13: Type Header unavailable", "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.plasma.kickoff/contents/ui/Header.qml:73:9: Type KirigamiComponents.AvatarButton unavailable", "qrc:/qt/qml/org/kde/kirigamiaddons/components/AvatarButton.qml: module \"kvantum\" is not installed")
Nov 24 22:15:02.586883 wombat-pc plasmashell[2247]: QQmlComponent: Component is not ready
Nov 24 22:15:02.586902 wombat-pc plasmashell[2247]: file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/plasmoids/org.kde.panel/contents/ui/LayoutManager.js:26: TypeError: Value is null and could not be converted to an object
Nov 24 22:15:02.588997 wombat-pc plasmashell[2247]: kf.plasma.quick: "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/shells/org.kde.plasma.desktop/contents/applet/AppletError.qml" 
                                                     "Error loading QML file.\nmodule \"kvantum\" is not installed\n"
Nov 24 22:15:02.589005 wombat-pc plasmashell[2247]: kf.plasma.quick: "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/shells/org.kde.plasma.desktop/contents/applet/AppletError.qml" 
                                                     "Error loading QML file.\nmodule \"kvantum\" is not installed\n"
Nov 24 22:15:02.589010 wombat-pc plasmashell[2247]: kf.plasma.quick: "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/shells/org.kde.plasma.desktop/contents/applet/AppletError.qml" 
                                                     "Error loading QML file.\nmodule \"kvantum\" is not installed\n"
Nov 24 22:15:02.589015 wombat-pc plasmashell[2247]: kf.plasma.quick: "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/shells/org.kde.plasma.desktop/contents/applet/AppletError.qml" 
                                                     "Error loading QML file.\nmodule \"kvantum\" is not installed\n"
Nov 24 22:15:02.589020 wombat-pc plasmashell[2247]: kf.plasma.quick: "file:///nix/store/vy5jcq8nfkhrfxxyihvv7c6wbds052jw-plasma-desktop-6.2.3/share/plasma/shells/org.kde.plasma.desktop/contents/applet/AppletError.qml" 
                                                     "Error loading QML file.\nmodule \"kvantum\" is not installed\n"
Nov 24 22:17:39.821804 wombat-pc systemd[1787]: Stopping KDE Plasma Workspace...
Nov 24 22:17:39.931746 wombat-pc systemd[1787]: Stopped KDE Plasma Workspace.
Nov 24 22:17:39.931760 wombat-pc systemd[1787]: plasma-plasmashell.service: Consumed 1.256s CPU time, 102.1M memory peak.

```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0-zen1, NixOS, 25.05 (Warbler), 25.05.20241124.140d801`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/run/current-system/nixpkgs`
 ```
nixpkgs commit 0705964c881cea8896474610188905ba41b59b08

## Notify maintainers

@romildo
@Scrumplex

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359129
