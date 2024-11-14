From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: backport more patches recommended by upstream
Date: Thu, 14 Nov 2024 16:24:09 +0000
Message-ID: <355932.patch.0ddab62d3d83@nixpkgs.nixlore.dev>
In-Reply-To: <355932@nixpkgs.nixlore.dev>
References: <355932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355932/commits/0ddab62d3d834015f0a89e249cc47e41e5b7cde2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix SDDM misbehaving with multiple displays.
---
 .../libraries/qt-6/modules/qtdeclarative.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
index 42f5bfd76b88..5ca2fb74b498 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
@@ -37,6 +37,16 @@ qtModule {
       url = "https://github.com/qt/qtdeclarative/commit/0ae3697cf40bcd3ae1de20621abad17cf6c5f52d.patch";
       hash = "sha256-YuTHqHCWOsqUOATfaAZRxPSwMsFNylxoqnqCeW5kPjs=";
     })
+    # Backport patches to fix SDDM multi-screen issues
+    (fetchpatch2 {
+      url = "https://github.com/qt/qtdeclarative/commit/104b0d6e88ce6781c9d31cf0dd14dfe99988b789.patch";
+      hash = "sha256-fWjFvaSnDcqquqfNkwEIHlp2Cxmf4DmWmQyYhEj9Jbw=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/qt/qtdeclarative/commit/fbdbed919f59cc7b4520f5aab2149f4c99b63e24.patch";
+      excludes = [ "tests/auto/qml/qv4mm/tst_qv4mm.cpp" ];
+      hash = "sha256-YsB81v0apTK+GdzVa3oMe4akcz5sxuI3aUjCLu1bTJ8=";
+    })
   ];
 
   cmakeFlags = [
