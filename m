From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] qbittorrent: fix build with Qt 6.9
Date: Thu, 03 Apr 2025 21:35:52 +0000
Message-ID: <395862.patch.60f0515338b1@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/60f0515338b1eff366386b8e74701d9263655ad6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbittorrent/package.nix  |  7 +++++++
 pkgs/by-name/qb/qbittorrent/qt-6.9.patch | 14 ++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/qb/qbittorrent/qt-6.9.patch

diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
index 102c0f747396..ecb3243eb1bf 100644
--- a/pkgs/by-name/qb/qbittorrent/package.nix
+++ b/pkgs/by-name/qb/qbittorrent/package.nix
@@ -29,6 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8gSSUgYx0CSSb3ackFknZ9r0cWFLxkC7a3Tj8QJaylc=";
   };
 
+  # Partial backport of https://github.com/qbittorrent/qBittorrent/commit/a6809efbbbdf18a1b66df9c89d0d0aeefd78f461
+  # to fix build with Qt 6.9.
+  # FIXME: remove in next update
+  patches = [
+    ./qt-6.9.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/by-name/qb/qbittorrent/qt-6.9.patch b/pkgs/by-name/qb/qbittorrent/qt-6.9.patch
new file mode 100644
index 000000000000..3efe7fac60bc
--- /dev/null
+++ b/pkgs/by-name/qb/qbittorrent/qt-6.9.patch
@@ -0,0 +1,14 @@
+diff --git a/src/base/http/types.h b/src/base/http/types.h
+index 156ddf6c0381..4b0b99a5914e 100644
+--- a/src/base/http/types.h
++++ b/src/base/http/types.h
+@@ -29,7 +29,10 @@
+ 
+ #pragma once
+ 
++#include <QByteArray>
++#include <QHash>
+ #include <QHostAddress>
++#include <QMap>
+ #include <QString>
+ #include <QVector>
\ No newline at end of file
