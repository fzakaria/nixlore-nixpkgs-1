From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] haskellPackages.miso-examples: fix build on js backend
Date: Sun, 05 Jan 2025 01:30:43 +0000
Message-ID: <371032.patch.7a25c988dbf2@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/7a25c988dbf276c96cb1c4934d1599ebca136972
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghcjs-9.x.nix     | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index b20f2dfbc8fc..4f7a23d04d10 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -41,4 +41,17 @@ with haskellLib;
       (drv: {
         jsaddle-webkit2gtk = null;
       });
+
+  miso-examples = pkgs.lib.pipe super.miso-examples [
+    (addBuildDepends (
+      with self;
+      [
+        aeson
+        ghcjs-base
+        jsaddle-warp
+        miso
+        servant
+      ]
+    ))
+  ];
 })
