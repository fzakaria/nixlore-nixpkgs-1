From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.dde-shell: fix qml models import in qt 6.9
Date: Mon, 30 Jun 2025 06:23:40 +0000
Message-ID: <421168.patch.ad810bfeb01f@nixpkgs.nixlore.dev>
In-Reply-To: <421168@nixpkgs.nixlore.dev>
References: <421168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421168/commits/ad810bfeb01f00fa0c13f7a533aae48f8c9dcc67
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb11b0b07220b1f636c7774916de7630aef53810)
---
 pkgs/desktops/deepin/core/dde-shell/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/desktops/deepin/core/dde-shell/default.nix b/pkgs/desktops/deepin/core/dde-shell/default.nix
index be854c40b97a..deba291f1ce8 100644
--- a/pkgs/desktops/deepin/core/dde-shell/default.nix
+++ b/pkgs/desktops/deepin/core/dde-shell/default.nix
@@ -40,6 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/linuxdeepin/dde-shell/commit/936d62a2c20398b9ca6ae28f9101dd288c8b1678.patch";
       hash = "sha256-u5TcPy2kZsOLGUgjTGZ5JX3mWnr/rOQ3SWBRyjWEiw4=";
     })
+    (fetchpatch {
+      name = "adapt-import-change-of-QtQml-Models-in-Qt-6_9.patch";
+      url = "https://github.com/linuxdeepin/dde-shell/commit/ad92c160508a5eb53fd5af558ef1b1ba881b97ac.patch";
+      hash = "sha256-3GdkbFEt51EP04RQN54EDsGyXkeZoWhbnQAHkwjUeGY=";
+    })
 
   ];
 
