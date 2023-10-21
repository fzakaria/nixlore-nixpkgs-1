From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gns3-gui: fix running on Wayland
Date: Sat, 21 Oct 2023 02:38:35 +0000
Message-ID: <262437.patch.b2192f0e719c@nixpkgs.nixlore.dev>
In-Reply-To: <262437@nixpkgs.nixlore.dev>
References: <262437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262437/commits/b2192f0e719c1d2e0a10288490bbd3c2070f847b
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running GNS3 on Wayland it currently crashes on startup as it's
missing the Wayland backend.
---
 pkgs/applications/networking/gns3/gui.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/gns3/gui.nix b/pkgs/applications/networking/gns3/gui.nix
index a9537d993171..20d913ce26fe 100644
--- a/pkgs/applications/networking/gns3/gui.nix
+++ b/pkgs/applications/networking/gns3/gui.nix
@@ -33,6 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     setuptools
     sip_4 (pyqt5.override { withWebSockets = true; })
     truststore
+    qt5.qtwayland
   ] ++ lib.optionals (pythonOlder "3.9") [
     importlib-resources
   ];
