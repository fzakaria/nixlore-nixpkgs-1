From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.libqtxdg: 4.0.0 -> 4.0.1
Date: Thu, 17 Oct 2024 17:32:13 +0000
Message-ID: <349330.patch.05172055a181@nixpkgs.nixlore.dev>
In-Reply-To: <349330@nixpkgs.nixlore.dev>
References: <349330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349330/commits/05172055a181b78e4d2a85f65a8ebdc9883b6521
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/libqtxdg/compare/4.0.0...4.0.1
---
 pkgs/desktops/lxqt/libqtxdg/default.nix |   6 +-
 pkgs/desktops/lxqt/libqtxdg/qt68.patch  | 328 ------------------------
 2 files changed, 2 insertions(+), 332 deletions(-)
 delete mode 100644 pkgs/desktops/lxqt/libqtxdg/qt68.patch

diff --git a/pkgs/desktops/lxqt/libqtxdg/default.nix b/pkgs/desktops/lxqt/libqtxdg/default.nix
index 13fd763f7eb1..5de096ee29e1 100644
--- a/pkgs/desktops/lxqt/libqtxdg/default.nix
+++ b/pkgs/desktops/lxqt/libqtxdg/default.nix
@@ -7,7 +7,7 @@
 , lxqt-build-tools
 , wrapQtAppsHook
 , gitUpdater
-, version ? "4.0.0"
+, version ? "4.0.1"
 }:
 
 stdenv.mkDerivation rec {
@@ -20,12 +20,10 @@ stdenv.mkDerivation rec {
     rev = version;
     hash = {
       "3.12.0" = "sha256-y+3noaHubZnwUUs8vbMVvZPk+6Fhv37QXUb//reedCU=";
-      "4.0.0" = "sha256-TTFgkAI3LulYGuqdhorkjNYyo942y1oFy5SRAKl9ZxU=";
+      "4.0.1" = "sha256-h8uHIB0KuSHQVHI61h5BmpvpJHumloHMKN3GabH66EM=";
     }."${version}";
   };
 
-  patches = lib.optionals (lib.versionAtLeast version "4") [ ./qt68.patch ];
-
   nativeBuildInputs = [
     cmake
     lxqt-build-tools
diff --git a/pkgs/desktops/lxqt/libqtxdg/qt68.patch b/pkgs/desktops/lxqt/libqtxdg/qt68.patch
deleted file mode 100644
index 058056a52c14..000000000000
--- a/pkgs/desktops/lxqt/libqtxdg/qt68.patch
+++ /dev/null
@@ -1,328 +0,0 @@
-https://github.com/lxqt/libqtxdg/pull/307
-
-From 37348365b127b5a3335e68a1807de34acc0caf7e Mon Sep 17 00:00:00 2001
-From: Tsu Jan <tsujan2000@gmail.com>
-Date: Sat, 14 Sep 2024 00:36:02 +0330
-Subject: [PATCH 1/2] =?UTF-8?q?Fix=20compilation=20with=20Qt=20=E2=89=A5?=
- =?UTF-8?q?=206.8?=
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Closes https://github.com/lxqt/libqtxdg/issues/306
----
- src/qtxdg/xdgmimetype.h             |  4 +-
- src/xdgiconloader/xdgiconloader.cpp | 93 ++++++++++++++++++++++++++---
- src/xdgiconloader/xdgiconloader_p.h |  4 ++
- 3 files changed, 92 insertions(+), 9 deletions(-)
-
-diff --git a/src/qtxdg/xdgmimetype.h b/src/qtxdg/xdgmimetype.h
-index 7bca798..59e53bd 100644
---- a/src/qtxdg/xdgmimetype.h
-+++ b/src/qtxdg/xdgmimetype.h
-@@ -72,12 +72,12 @@ class QTXDG_API XdgMimeType : public QMimeType {
-      */
-     bool operator==(const XdgMimeType &other) const
-     {
--        return QMimeType::operator==(other);
-+        return name() == other.name();
-     }
- 
-     inline bool operator!=(const XdgMimeType &other) const
-     {
--        return !QMimeType::operator==(other);
-+        return !operator==(other);
-     }
- 
-     void swap(XdgMimeType &other) noexcept;
-diff --git a/src/xdgiconloader/xdgiconloader.cpp b/src/xdgiconloader/xdgiconloader.cpp
-index 1c040c2..c6967a0 100644
---- a/src/xdgiconloader/xdgiconloader.cpp
-+++ b/src/xdgiconloader/xdgiconloader.cpp
-@@ -757,7 +757,11 @@ QSize XdgIconLoaderEngine::actualSize(const QSize &size, QIcon::Mode mode,
- }
- 
- // XXX: duplicated from qiconloader.cpp, because this symbol isn't exported :(
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+QPixmap PixmapEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State state, qreal scale)
-+#else
- QPixmap PixmapEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State state)
-+#endif
- {
-     Q_UNUSED(state);
- 
-@@ -766,18 +770,46 @@ QPixmap PixmapEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State st
-     if (basePixmap.isNull())
-         basePixmap.load(filename);
- 
-+    // see QPixmapIconEngine::adjustSize
-     QSize actualSize = basePixmap.size();
-     // If the size of the best match we have (basePixmap) is larger than the
-     // requested size, we downscale it to match.
-     if (!actualSize.isNull() && (actualSize.width() > size.width() || actualSize.height() > size.height()))
-         actualSize.scale(size, Qt::KeepAspectRatio);
- 
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+    // see QIconPrivate::pixmapDevicePixelRatio
-+    qreal calculatedDpr;
-+    QSize targetSize = size * scale;
-+    if ((actualSize.width() == targetSize.width() && actualSize.height() <= targetSize.height()) ||
-+        (actualSize.width() <= targetSize.width() && actualSize.height() == targetSize.height()))
-+    {
-+        // Correctly scaled for dpr, just having different aspect ratio
-+        calculatedDpr = scale;
-+    }
-+    else
-+    {
-+        qreal ratio = 0.5 * (qreal(actualSize.width()) / qreal(targetSize.width()) +
-+                             qreal(actualSize.height() / qreal(targetSize.height())));
-+        calculatedDpr = qMax(qreal(1.0), scale * ratio);
-+    }
-+
-+
-+    QString key = QLatin1String("$qt_theme_")
-+                  % HexString<quint64>(basePixmap.cacheKey())
-+                  % HexString<quint8>(mode)
-+                  % HexString<quint64>(QGuiApplication::palette().cacheKey())
-+                  % HexString<uint>(actualSize.width())
-+                  % HexString<uint>(actualSize.height())
-+                  % HexString<quint16>(qRound(calculatedDpr * 1000));
-+#else
-     QString key = QLatin1String("$qt_theme_")
-                   % HexString<qint64>(basePixmap.cacheKey())
-                   % HexString<int>(mode)
-                   % HexString<qint64>(QGuiApplication::palette().cacheKey())
-                   % HexString<int>(actualSize.width())
-                   % HexString<int>(actualSize.height());
-+#endif
- 
-     QPixmap cachedPixmap;
-     if (QPixmapCache::find(key, &cachedPixmap)) {
-@@ -789,6 +821,9 @@ QPixmap PixmapEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State st
-             cachedPixmap = basePixmap;
-         if (QGuiApplication *guiApp = qobject_cast<QGuiApplication *>(qApp))
-             cachedPixmap = static_cast<QGuiApplicationPrivate*>(QObjectPrivate::get(guiApp))->applyQIconStyleHelper(mode, cachedPixmap);
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+        cachedPixmap.setDevicePixelRatio(calculatedDpr);
-+#endif
-         QPixmapCache::insert(key, cachedPixmap);
-     }
-     return cachedPixmap;
-@@ -796,21 +831,39 @@ QPixmap PixmapEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State st
- 
- // NOTE: For SVG, QSvgRenderer is used to prevent our icon handling from
- // being broken by icon engines that register themselves for SVG.
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+QPixmap ScalableEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State state, qreal scale)
-+#else
- QPixmap ScalableEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State state)
-+#endif
- {
-     QPixmap pm;
-     if (size.isEmpty())
-         return pm;
- 
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+    QString key = QLatin1String("lxqt_")
-+                  % filename
-+                  % HexString<quint8>(mode)
-+                  % HexString<int>(state)
-+                  % HexString<uint>(size.width())
-+                  % HexString<uint>(size.height())
-+                  % HexString<quint16>(qRound(scale * 1000));
-+#else
-     QString key = QLatin1String("lxqt_")
-                   % filename
-                   % HexString<int>(mode)
-                   % HexString<int>(state)
-                   % HexString<int>(size.width())
-                   % HexString<int>(size.height());
-+#endif
-     if (!QPixmapCache::find(key, &pm))
-     {
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+        int icnSize = qMin(size.width(), size.height()) * scale;
-+#else
-         int icnSize = qMin(size.width(), size.height());
-+#endif
-         pm = QPixmap(icnSize, icnSize);
-         pm.fill(Qt::transparent);
- 
-@@ -824,8 +877,12 @@ QPixmap ScalableEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State
-         }
- 
-         svgIcon = QIcon(pm);
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+        pm = svgIcon.pixmap(size, scale, mode, state);
-+#else
-         if (QIconEngine *engine = svgIcon.data_ptr() ? svgIcon.data_ptr()->engine : nullptr)
-             pm = engine->pixmap(size, mode, state);
-+#endif
-         QPixmapCache::insert(key, pm);
-     }
- 
-@@ -838,7 +895,11 @@ static const QString STYLE = QStringLiteral("\n.ColorScheme-Text, .ColorScheme-N
- // NOTE: Qt palette does not have any colors for positive/negative text
- // .ColorScheme-PositiveText,ColorScheme-NegativeText {color:%4;}
- 
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+QPixmap ScalableFollowsColorEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State state, qreal scale)
-+#else
- QPixmap ScalableFollowsColorEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State state)
-+#endif
- {
-     QPixmap pm;
-     if (size.isEmpty())
-@@ -866,6 +927,16 @@ QPixmap ScalableFollowsColorEntry::pixmap(const QSize &size, QIcon::Mode mode, Q
-         }
-         hCol = pal.highlight().color().name();
-     }
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+    QString key = QLatin1String("lxqt_")
-+                  % filename
-+                  % HexString<quint8>(mode)
-+                  % HexString<int>(state)
-+                  % HexString<uint>(size.width())
-+                  % HexString<uint>(size.height())
-+                  % HexString<quint16>(qRound(scale * 1000))
-+                  % txtCol % bgCol % hCol;
-+#else
-     QString key = QLatin1String("lxqt_")
-                   % filename
-                   % HexString<int>(mode)
-@@ -873,9 +944,14 @@ QPixmap ScalableFollowsColorEntry::pixmap(const QSize &size, QIcon::Mode mode, Q
-                   % HexString<int>(size.width())
-                   % HexString<int>(size.height())
-                   % txtCol % bgCol % hCol;
-+#endif
-     if (!QPixmapCache::find(key, &pm))
-     {
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+        int icnSize = qMin(size.width(), size.height()) * scale;
-+#else
-         int icnSize = qMin(size.width(), size.height());
-+#endif
-         pm = QPixmap(icnSize, icnSize);
-         pm.fill(Qt::transparent);
- 
-@@ -926,8 +1002,12 @@ QPixmap ScalableFollowsColorEntry::pixmap(const QSize &size, QIcon::Mode mode, Q
-         // for QIcon::pixmap() to handle states and modes,
-         // especially the disabled mode.
-         svgIcon = QIcon(pm);
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+        pm = svgIcon.pixmap(size, scale, mode, state);
-+#else
-         if (QIconEngine *engine = svgIcon.data_ptr() ? svgIcon.data_ptr()->engine : nullptr)
-             pm = engine->pixmap(size, mode, state);
-+#endif
-         QPixmapCache::insert(key, pm);
-     }
- 
-@@ -937,13 +1017,7 @@ QPixmap ScalableFollowsColorEntry::pixmap(const QSize &size, QIcon::Mode mode, Q
- QPixmap XdgIconLoaderEngine::pixmap(const QSize &size, QIcon::Mode mode,
-                                  QIcon::State state)
- {
--    ensureLoaded();
--
--    QIconLoaderEngineEntry *entry = entryForSize(m_info, size);
--    if (entry)
--        return entry->pixmap(size, mode, state);
--
--    return QPixmap();
-+    return scaledPixmap(size, mode, state, 1.0);
- }
- 
- QString XdgIconLoaderEngine::key() const
-@@ -967,8 +1041,13 @@ QPixmap XdgIconLoaderEngine::scaledPixmap(const QSize &size, QIcon::Mode mode, Q
- {
-     ensureLoaded();
-     const int integerScale = qCeil(scale);
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+    QIconLoaderEngineEntry *entry = entryForSize(m_info, size, integerScale);
-+    return entry ? entry->pixmap(size, mode, state, scale) : QPixmap();
-+#else
-     QIconLoaderEngineEntry *entry = entryForSize(m_info, size / integerScale, integerScale);
-     return entry ? entry->pixmap(size, mode, state) : QPixmap();
-+#endif
- }
- 
- QList<QSize> XdgIconLoaderEngine::availableSizes(QIcon::Mode mode, QIcon::State state)
-diff --git a/src/xdgiconloader/xdgiconloader_p.h b/src/xdgiconloader/xdgiconloader_p.h
-index 7fc9896..6c5f17f 100644
---- a/src/xdgiconloader/xdgiconloader_p.h
-+++ b/src/xdgiconloader/xdgiconloader_p.h
-@@ -63,7 +63,11 @@ class XdgIconLoader;
- 
- struct ScalableFollowsColorEntry : public ScalableEntry
- {
-+#if (QT_VERSION >= QT_VERSION_CHECK(6,8,0))
-+    QPixmap pixmap(const QSize &size, QIcon::Mode mode, QIcon::State state, qreal scale) override;
-+#else
-     QPixmap pixmap(const QSize &size, QIcon::Mode mode, QIcon::State state) override;
-+#endif
- };
- 
- //class QIconLoaderEngine : public QIconEngine
-
-From 639b1c454becc28b66fc7175ba0d709977e17c83 Mon Sep 17 00:00:00 2001
-From: Tsu Jan <tsujan2000@gmail.com>
-Date: Sat, 14 Sep 2024 17:26:43 +0330
-Subject: [PATCH 2/2] Updated `QDomDocument::setContent`
-
----
- src/qtxdg/xdgmenu.cpp               |  2 +-
- src/qtxdg/xdgmenureader.cpp         | 13 +++++--------
- src/xdgiconloader/xdgiconloader.cpp |  1 -
- 3 files changed, 6 insertions(+), 10 deletions(-)
-
-diff --git a/src/qtxdg/xdgmenu.cpp b/src/qtxdg/xdgmenu.cpp
-index 36a9169..fbb579c 100644
---- a/src/qtxdg/xdgmenu.cpp
-+++ b/src/qtxdg/xdgmenu.cpp
-@@ -227,7 +227,7 @@ void XdgMenuPrivate::load(const QString& fileName)
-         qWarning() << QString::fromLatin1("%1 not loading: %2").arg(fileName, file.errorString());
-         return;
-     }
--    mXml.setContent(&file, true);
-+    mXml.setContent(&file, QDomDocument::ParseOption::UseNamespaceProcessing);
- }
- 
- 
-diff --git a/src/qtxdg/xdgmenureader.cpp b/src/qtxdg/xdgmenureader.cpp
-index ede9c7b..8424bdc 100644
---- a/src/qtxdg/xdgmenureader.cpp
-+++ b/src/qtxdg/xdgmenureader.cpp
-@@ -79,16 +79,13 @@ bool XdgMenuReader::load(const QString& fileName, const QString& baseDir)
-     //qDebug() << "Load file:" << mFileName;
-     mMenu->addWatchPath(mFileName);
- 
--    QString errorStr;
--    int errorLine;
--    int errorColumn;
--
--    if (!mXml.setContent(&file, true, &errorStr, &errorLine, &errorColumn))
-+    QDomDocument::ParseResult res = mXml.setContent(&file, QDomDocument::ParseOption::UseNamespaceProcessing);
-+    if (!res)
-     {
-         mErrorStr = QString::fromLatin1("Parse error at line %1, column %2:\n%3")
--                        .arg(errorLine)
--                        .arg(errorColumn)
--                        .arg(errorStr);
-+                        .arg(res.errorLine)
-+                        .arg(res.errorColumn)
-+                        .arg(res.errorMessage);
-        return false;
-     }
- 
-diff --git a/src/xdgiconloader/xdgiconloader.cpp b/src/xdgiconloader/xdgiconloader.cpp
-index c6967a0..c299cca 100644
---- a/src/xdgiconloader/xdgiconloader.cpp
-+++ b/src/xdgiconloader/xdgiconloader.cpp
-@@ -794,7 +794,6 @@ QPixmap PixmapEntry::pixmap(const QSize &size, QIcon::Mode mode, QIcon::State st
-         calculatedDpr = qMax(qreal(1.0), scale * ratio);
-     }
- 
--
-     QString key = QLatin1String("$qt_theme_")
-                   % HexString<quint64>(basePixmap.cacheKey())
-                   % HexString<quint8>(mode)
