From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Sun, 22 Sep 2024 09:06:38 +0000
Message-ID: <343456.c2366225380@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-2366225380
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've investigated this problem with the docks on Qt 6.7.2 - they do not open once the last tab is closed -  and it turned out that KDDockWidgets 1 (including the latest 1.7) are designed to restore them incompatibly with the way Qt 6.5+ works.

When MuseScore calls `setVisible(true)` in `DockBase::open` to show a previously closed dock widget those panel was also closed, the expected call chain to recreate the panel (frame) is this:
```
muse::dock::DockWindowActionsController::toggleOpened
muse::dock::DockWindow::toggleDock
muse::dock::DockBase::open
KDDockWidgets::QWidgetAdapter::show
QQuickItem::setVisible(true)
QQuickItemPrivate::setVisible(true)
QQuickItemPrivate::setEffectiveVisibleRecur(calcEffectiveVisible()/*=true*/)
QQuickItemPrivate::itemChange
KDDockWidgets::QWidgetAdapter::itemChange
KDDockWidgets::DockWidgetQuick::event
KDDockWidgets::DockWidgetBase::onShown
KDDockWidgets::DockWidgetBase::Private::maybeRestoreToPreviousPosition
KDDockWidgets::DockWidgetBase::Private::restoreToPreviousPosition
KDDockWidgets::LayoutWidget::restorePlaceholder
KDDockWidgets::DefaultWidgetFactory::createFrame
```

However, in Qt 6.5 and later the chain ends at `QQuickItemPrivate::setEffectiveVisibleRecur` since after https://github.com/qt/qtdeclarative/commit/d1b9a4cacfb966cf0a37983d8f8044f3aedf5de3 `calcEffectiveVisible()` returns `false` for an item without a parent (and a dock without a panel has none).

KDDockWidgets have redesigned this in https://github.com/KDAB/KDDockWidgets/commit/764385de9f9dd88c2685e42ef65e1daaaca3d679 which went into the 2.0.0 release. Updating to the latest KDDockWidgets (it still supports Qt 6.2+) seems to be the best way forward.
