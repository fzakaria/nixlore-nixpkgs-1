From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Modules are missing in Plasma 6
Date: Sat, 02 Mar 2024 16:51:27 +0000
Message-ID: <292665.c1974849345@nixpkgs.nixlore.dev>
In-Reply-To: <292665@nixpkgs.nixlore.dev>
References: <292665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292665#issuecomment-1974849345
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did the following
```
git clone https://github.com/Svenum/kde-plasmoid-betterinlineclock.git
cd kde-plasmoid-betterinlineclock
git checkout plasma6
nix shell self#kdePackages.plasma-sdk
plasmoidviewer -a ./org.kde.plasma.betterinlineclock
```
What I got is
```
QML debugging is enabled. Only use this in a safe environment.
kf.svg: The theme "Adapta" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
kf.svg: The theme "Adapta" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
kf.plasma.core: The theme "Adapta" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
kf.plasma.core: The theme "Adapta" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
qml: View QML loaded
kf.plasma.quick: Applet preload policy set to 1
file:///nix/store/m92rr9yv1j0y0pnh3p7r8ms0mbp81cad-plasma-desktop-6.0.0/share/plasma/plasmoids/org.kde.desktopcontainment/contents/ui/main.qml:196:25: QML FolderViewDropArea (parent or ancestor of QQuickLayoutAttached): Binding loop detected for property "minimumWidth"
Toolbox not loading, toolbox package is either invalid or disabled.
qml: New Containment: ContainmentItem_QML_42(0x1d7e300, "desktop")
QQmlComponent: Component is not ready
kf.plasma.quick: error when loading applet "org.kde.plasma.betterinlineclock" QList("file:///home/ilya/kde-plasmoid-betterinlineclock/org.kde.plasma.betterinlineclock/contents/ui/main.qml:27:1: module \"org.kde.plasma.calendar\" is not installed")
kf.svg: The theme "Adapta" uses the legacy metadata.desktop. Consider contacting the author and asking them update it to use the newer JSON format.
```
