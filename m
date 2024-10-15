From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mkvtoolnix
Date: Tue, 15 Oct 2024 18:30:32 +0000
Message-ID: <348851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348851
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build mkvtoolnix

### Build log

https://hydra.nixos.org/build/274923144
```
src/mkvtoolnix-gui/util/media_player.cpp:43:9: error: invalid use of incomplete type 'class QDebug'
```
### Additional context

This patch works, but it’s not clear to me if this is an upstream issue or a packaging issue (as the include is in the accompanying cpp, so not clear why it now needs to be in the header).
```diff
diff --git a/src/mkvtoolnix-gui/util/media_player.h b/src/mkvtoolnix-gui/util/media_player.h
index 192e9de25..e7085bb43 100644
--- a/src/mkvtoolnix-gui/util/media_player.h
+++ b/src/mkvtoolnix-gui/util/media_player.h
@@ -2,6 +2,7 @@
 
 #include "common/common_pch.h"
 
+#include <QDebug>
 #include <QObject>
 #include <QMediaPlayer>
```
### Notify maintainers

@codyopel @rnhmjoj

### Metadata

Hydra

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348851
