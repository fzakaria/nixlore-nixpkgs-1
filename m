From: "yuanw" <me@yuanwang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] try to add webchannel for darwin
Date: Sun, 19 Jan 2025 15:31:25 +0000
Message-ID: <375088.patch.121f099686c5@nixpkgs.nixlore.dev>
In-Reply-To: <375088@nixpkgs.nixlore.dev>
References: <375088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375088/commits/121f099686c552e9425d75101395eb28dbbfff19
X-GitHub-Login: yuanw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index a44e8b89dfa9..4d11a63fd3f7 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -14,6 +14,7 @@
   pythonOlder,
   mesa,
   withMultimedia ? true,
+  withWebChannel ? true,
   withWebSockets ? true,
   withLocation ? true,
   # Not currently part of PyQt6
@@ -114,6 +115,7 @@ buildPythonPackage rec {
     ]
     # ++ lib.optional withConnectivity qtconnectivity
     ++ lib.optional withWebSockets qtwebsockets
+    ++ lib.optional withWebChannel qtwebchannel
     ++ lib.optional withLocation qtlocation;
 
   propagatedBuildInputs =
@@ -141,6 +143,8 @@ buildPythonPackage rec {
     ]
     ++ lib.optional withWebSockets "PyQt6.QtWebSockets"
     ++ lib.optional withMultimedia "PyQt6.QtMultimedia"
+    ++ lib.optional withWebChannel "PyQt6.QtWebChannel"
+
     # ++ lib.optional withConnectivity "PyQt6.QtConnectivity"
     ++ lib.optional withLocation "PyQt6.QtPositioning";
 
