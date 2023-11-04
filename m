From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] pyqt6-webengine: remove qtwebengine from nativeBuildInputs
Date: Sat, 04 Nov 2023 21:36:09 +0000
Message-ID: <265528.patch.5e74720ca83d@nixpkgs.nixlore.dev>
In-Reply-To: <265528@nixpkgs.nixlore.dev>
References: <265528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265528/commits/5e74720ca83d0f283dc8d0b15f40bd5aea8f5889
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The buildPlatform qtwebengine is not needed.  Since qtwebengine also
appears in buildInputs the hostPlatform qtwebengine will be depended
upon correctly.
---
 pkgs/development/python-modules/pyqt6-webengine.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyqt6-webengine.nix b/pkgs/development/python-modules/pyqt6-webengine.nix
index d3b70a02f77d..9ee08a7d5787 100644
--- a/pkgs/development/python-modules/pyqt6-webengine.nix
+++ b/pkgs/development/python-modules/pyqt6-webengine.nix
@@ -51,7 +51,6 @@ buildPythonPackage rec {
     pkg-config
     lndir
     sip
-    qtwebengine
     qmake
     pyqt-builder
   ];
