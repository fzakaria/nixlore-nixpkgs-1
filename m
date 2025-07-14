From: "tjenssen" <tjenssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package request] Qt Design Studio
Date: Mon, 14 Jul 2025 12:25:56 +0000
Message-ID: <419978.c3069298147@nixpkgs.nixlore.dev>
In-Reply-To: <419978@nixpkgs.nixlore.dev>
References: <419978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419978#issuecomment-3069298147
X-GitHub-Login: tjenssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a missing #include QJsonValue in qtcreator\src\libs\3rdparty\qrcodegen\src\qrcodeimageprovider.cpp

It was not a problem because of pre-compiled headers or because we used Qt 6.8.2 for that release(at least this is my guess).

I won't be able to do anything in that direction in the next few weeks, so I hope you can add that simple patch somehow to your build process.

diff --git a/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp b/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp
index 4bf33a3a7e1..4b516b662a2 100644
--- a/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp
+++ b/src/libs/3rdparty/qrcodegen/src/qrcodeimageprovider.cpp
@@ -5,6 +5,7 @@
 #include "qrcodegen.h"

 #include <QJsonDocument>
+#include <QJsonValue>
 #include <QPainter>
 #include <QSvgRenderer>
