From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Mon, 10 Jun 2024 07:32:58 +0000
Message-ID: <318552.c2157550507@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#issuecomment-2157550507
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pluiedev it should also be marked as broken on Darwin for two reasons:

1) Clang errors - there's a few of those that can be patched (see patch below), but the big problem is (2)
2) Project relies on an obsolete Darwin framework - QTKit - which has been deprecated by Apple around 10 years ago. That framework is still around in `x86_64-darwin`, but it definitely won't work on `aarch64-darwin`.

![image](https://github.com/NixOS/nixpkgs/assets/3139724/ddc6273e-c57d-4a36-abd8-635d9c48322d)

I've tested it on macOS Sonoma 14.5 (on Apple Silicon) - and does not compile.

Patch for (1)
```
diff --git a/doomsday/apps/client/src/ui/dialogs/filedownloaddialog.cpp b/doomsday/apps/client/src/ui/dialogs/filedownloaddialog.cpp
index 0d19eb1630..f56979ad96 100644
--- a/doomsday/apps/client/src/ui/dialogs/filedownloaddialog.cpp
+++ b/doomsday/apps/client/src/ui/dialogs/filedownloaddialog.cpp
@@ -21,6 +21,8 @@
 
 #include <de/charsymbols.h>
 
+#include <cmath>
+
 using namespace de;
 
 DENG_GUI_PIMPL(FileDownloadDialog)
@@ -47,7 +49,7 @@ DENG_GUI_PIMPL(FileDownloadDialog)
         if (!bytes.end) return;
 
         auto &indicator = self().progressIndicator();
-        indicator.setProgress(round<int>(100.0 * double(bytes.size())/double(bytes.end)));
+        indicator.setProgress((int)(round(100.0 * double(bytes.size())/double(bytes.end))));
 
         indicator.setText(tr("%1\n" _E(l)_E(F) "%2 file%3 / %4 MB")
                           .arg(message)
diff --git a/doomsday/apps/client/src/ui/widgets/cvarsliderwidget.cpp b/doomsday/apps/client/src/ui/widgets/cvarsliderwidget.cpp
index 2c3a424c00..eb8940b491 100644
--- a/doomsday/apps/client/src/ui/widgets/cvarsliderwidget.cpp
+++ b/doomsday/apps/client/src/ui/widgets/cvarsliderwidget.cpp
@@ -19,6 +19,8 @@
 #include "ui/widgets/cvarsliderwidget.h"
 #include <doomsday/console/var.h>
 
+#include <cmath>
+
 using namespace de;
 using namespace de::ui;
 
@@ -87,6 +89,6 @@ void CVarSliderWidget::setCVarValueFromWidget()
     }
     else
     {
-        CVar_SetInteger(d->var(), round<int>(value()));
+        CVar_SetInteger(d->var(), (int)(round(value())));
     }
 }
```
You could also allow `x86_64-darwin` only
