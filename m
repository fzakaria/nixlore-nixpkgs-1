From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtquick3d: fix clang-19 with upstream patch
Date: Mon, 11 Nov 2024 17:22:46 +0000
Message-ID: <355238.patch.195ff62f2af5@nixpkgs.nixlore.dev>
In-Reply-To: <355238@nixpkgs.nixlore.dev>
References: <355238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355238/commits/195ff62f2af587f97befcb1d9aee07318f71520f
X-GitHub-Login: paparodeo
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
