From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paperless-ngx: fix frontend build
Date: Tue, 02 Jan 2024 23:39:58 +0000
Message-ID: <278377.patch.464f0acace17@nixpkgs.nixlore.dev>
In-Reply-To: <278377@nixpkgs.nixlore.dev>
References: <278377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278377/commits/464f0acace170de5a7c0b125fa3c26f75b46db81
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paperless-ngx's frontend tries to build canvas node pacakge and fails
due to missing headers:

```
npm ERR! In file included from ../src/CanvasPattern.cc:6:
npm ERR! ../src/Image.h:18:10: fatal error: 'gif_lib.h' file not found
npm ERR! #include <gif_lib.h>
npm ERR!          ^~~~~~~~~~~
```

On darwin, canvas requires CoreText headers:

```
npm ERR! 1 warning generated.
npm ERR! ../src/register_font.cc:9:10: fatal error: 'CoreText/CoreText.h' file not found
npm ERR! #include <CoreText/CoreText.h>
npm ERR!          ^~~~~~~~~~~~~~~~~~~~~
```
---
 pkgs/applications/office/paperless-ngx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index 7cb012770695..bed241b75b6f 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -5,6 +5,8 @@
 , nixosTests
 , gettext
 , python3
+, giflib
+, darwin
 , ghostscript
 , imagemagickBig
 , jbig2enc
@@ -63,6 +65,9 @@ let
 
     buildInputs = [
       pango
+      giflib
+    ] ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.CoreText
     ];
 
     CYPRESS_INSTALL_BINARY = "0";
