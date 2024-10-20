From: "CnTeng" <rxsnakepi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sioyek: add qtwayland to buildInputs
Date: Sun, 20 Oct 2024 13:22:46 +0000
Message-ID: <350027.patch.2370c67b409d@nixpkgs.nixlore.dev>
In-Reply-To: <350027@nixpkgs.nixlore.dev>
References: <350027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350027/commits/2370c67b409da4f80db0701611db134d3a2afd46
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sioyek/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index 954e7ef197e0..dc4be19cfd06 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -24,17 +24,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MOqWitXnYn8efk2LSeAOhmpcxGn6hbvjXbNTXEDdxIM=";
   };
 
-  buildInputs = [
-    gumbo
-    harfbuzz
-    jbig2dec
-    mujs
-    mupdf
-    openjpeg
-    qt6.qt3d
-    qt6.qtbase
-    qt6.qtspeech
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ freetype ];
+  buildInputs =
+    [
+      gumbo
+      harfbuzz
+      jbig2dec
+      mujs
+      mupdf
+      openjpeg
+      qt6.qt3d
+      qt6.qtbase
+      qt6.qtspeech
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ freetype ];
 
   nativeBuildInputs = [
     installShellFiles
