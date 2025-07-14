From: "satk0" <satk0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package request] Qt Design Studio
Date: Mon, 14 Jul 2025 18:04:41 +0000
Message-ID: <419978.c3070483913@nixpkgs.nixlore.dev>
In-Reply-To: <419978@nixpkgs.nixlore.dev>
References: <419978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419978#issuecomment-3070483913
X-GitHub-Login: satk0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it right now.

After applying your patch:
```nix
  patches = [
    ./tjenssen.patch
  ];
```
tjenssen.patch:
```patch
diff --git a/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp b/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp
index 4bf33a3a7e1..4b516b662a2 100644
--- a/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp
+++ b/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp
@@ -5,6 +5,7 @@
#include "qrcodegen.h"

#include
+#include
#include
#include

```

 I got the following:
```bash
warning: Git tree '/mnt/hd1/programs/opensource/mine/qt-installer-nix' is dirty
error: builder for '/nix/store/g69fwpc89x68k8qklx3i68z0wqwrpj8z-qtdesignstudio-4.7.2.drv' failed with exit code 2;
       last 8 log lines:
       > Running phase: qtPreHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/h1pii2dg8ly11v67myl8i9yflqan7rzn-qds
       > source root is qds
       > Running phase: patchPhase
       > applying patch /nix/store/v4n5w4n4aw7dh2ihc2psvm6d6m9g4bq9-tjenssen.patch
       > patching file src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp
       > patch: **** unexpected end of file in patch
       For full logs, run 'nix log /nix/store/g69fwpc89x68k8qklx3i68z0wqwrpj8z-qtdesignstudio-4.7.2.drv'.
```
