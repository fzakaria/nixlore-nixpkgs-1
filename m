From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyqt6-webengine: remove qtwebengine from nativeBuildInputs
Date: Thu, 02 Nov 2023 07:24:14 +0000
Message-ID: <264962.patch.576af984d024@nixpkgs.nixlore.dev>
In-Reply-To: <264962@nixpkgs.nixlore.dev>
References: <264962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264962/commits/576af984d02465a0d91d3e0770a884e21722bcb5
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
