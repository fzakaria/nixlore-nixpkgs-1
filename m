From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/73] qt6.qtquick3d: fix clang-19 with upstream patch
Date: Thu, 07 Nov 2024 00:02:20 +0000
Message-ID: <354107.patch.95dbbb4994a2@nixpkgs.nixlore.dev>
In-Reply-To: <354107@nixpkgs.nixlore.dev>
References: <354107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354107/commits/95dbbb4994a2cadce9addaf574a91ac939c54630
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/qt/qtquick3d/commit/636a5558470ba0e0a4db1ca23dc72d96dfabeccf
---
 pkgs/development/libraries/qt-6/modules/qtquick3d.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
index 1c84856c0c12..fc40a408f4cc 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
@@ -2,10 +2,19 @@
 , qtbase
 , qtdeclarative
 , openssl
+, fetchpatch
 }:
 
 qtModule {
   pname = "qtquick3d";
   propagatedBuildInputs = [ qtbase qtdeclarative ];
   buildInputs = [ openssl ];
+  patches = [
+    # should be able to remove on next update
+    (fetchpatch {
+      name = "fix-clang-19-build.patch";
+      url = "https://github.com/qt/qtquick3d/commit/636a5558470ba0e0a4db1ca23dc72d96dfabeccf.patch";
+      hash = "sha256-xBzOoVWDWvpxbSHKWeeWY1ZVldsjoUeJqFcfpvjEWAg=";
+    })
+  ];
 }
