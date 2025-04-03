From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] remarkable-mouse: don't use python3Packages for dependencies
Date: Thu, 03 Apr 2025 15:25:14 +0000
Message-ID: <395785.patch.b1f5a3630457@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/b1f5a36304576c5ebf738a3dc3c6b81b9ac3f046
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/remarkable/remarkable-mouse/default.nix           | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
index 5a85f5ab4867..65f704a8a8d6 100644
--- a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
+++ b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
@@ -2,7 +2,10 @@
   lib,
   buildPythonApplication,
   fetchPypi,
-  python3Packages,
+  libevdev,
+  paramiko,
+  pynput,
+  screeninfo,
 }:
 
 buildPythonApplication rec {
@@ -14,7 +17,7 @@ buildPythonApplication rec {
     hash = "sha256-82P9tE3jiUlKBGZCiWDoL+9VJ06Bc+If+aMfcEEU90U=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = [
     screeninfo
     paramiko
     pynput
