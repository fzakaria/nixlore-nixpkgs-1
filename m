From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Tue, 14 Jan 2025 09:15:44 +0000
Message-ID: <373539.c2589394567@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2589394567
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your PR!

I had a quick look into this issue, I'll outline my findings here. Please let me know if I misunderstood/misinterpreted something.

Findings:
- lots of tools / ui-frameworks seem to use StartupWMClass differently on wayland than on X11, however they seem to adapt "wayland's style"
- it does not seem like the StartupWMClass specification changed:
  https://specifications.freedesktop.org/desktop-entry-spec/latest/recognized-keys.html
- this PR caused your issue: https://github.com/jellyfin/jellyfin-media-player/pull/515
  - does this set the wmClass appropriately? If not it will get fixed in an upcoming release:
    - https://bugreports.qt.io/browse/QTBUG-117772
    - change in question: https://codereview.qt-project.org/c/qt/qtbase/+/509724/3/src/plugins/platforms/xcb/qxcbwindow.cpp
- your mentioned upstream PR was created in October 2024, it was not merged: https://github.com/jellyfin/jellyfin-media-player/pull/771
- this worked before on X11 since it relied on the (unspecified) default behavior

Further notes:
- The set wmClass / app_id can be debugged via:
  - wayland: https://bugs.kde.org/show_bug.cgi?id=409967#c1
  - X11: `xprop | grep -i WM_CLASS`


First of all I have to say was surprised to see that the projects I looked into QT/GTK adapted this change without any change in the specification.
But since they did, and since I assume this PR breaks the icons for wayland, I don't see a point in trying to restore the prior behavior.
Even more so since it would distance us from the upstream changes.

What would make sense however would be to look into why setDesktopFileName does not have the desired effect on X11 systems.
https://doc.qt.io/qt-6/qguiapplication.html#desktopFileName-prop
Maybe some other attribute has to be set? If this can be figured out/fixed I'll happily approve this PR.

@bjornfor can you confirm that my findings are correct? Did you test this change on a wayland system?
