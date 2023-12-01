From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] qcoro: add Qt6 support
Date: Fri, 01 Dec 2023 13:18:13 +0000
Message-ID: <271444.patch.a5901c45f036@nixpkgs.nixlore.dev>
In-Reply-To: <271444@nixpkgs.nixlore.dev>
References: <271444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271444/commits/a5901c45f0369111bce272cf9067eaded48016b1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt6-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 4064306a141a..3a14df9b368f 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -38,6 +38,7 @@ makeScopeWithSplicing' {
   qca = pkgs.darwin.apple_sdk_11_0.callPackage ../development/libraries/qca {
     inherit (qt6) qtbase qt5compat;
   };
+  qcoro = callPackage ../development/libraries/qcoro { };
   packagekit-qt = callPackage ../tools/package-management/packagekit/qt.nix { };
 
   qt6ct = callPackage ../tools/misc/qt6ct { };
