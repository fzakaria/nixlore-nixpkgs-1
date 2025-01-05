From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtModule: remove code for macOS < 11
Date: Sun, 05 Jan 2025 04:29:14 +0000
Message-ID: <371059.patch.dbd5129dd3fb@nixpkgs.nixlore.dev>
In-Reply-To: <371059@nixpkgs.nixlore.dev>
References: <371059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371059/commits/dbd5129dd3fb641556752cbaef49bd89243580d3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/qtModule.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 44974bd228c8..7925983f0446 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -4,7 +4,6 @@
   buildPackages,
   mkDerivation,
   apple-sdk_13,
-  darwinMinVersionHook,
   perl,
   qmake,
   patches,
@@ -35,7 +34,6 @@ mkDerivation (
       # Per https://doc.qt.io/qt-5/macos.html#supported-versions
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         apple-sdk_13
-        (darwinMinVersionHook "10.13")
       ];
 
     nativeBuildInputs =
