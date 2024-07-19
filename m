From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add Information about Workaround
Date: Fri, 19 Jul 2024 12:28:51 +0000
Message-ID: <328426.patch.1ed5b156bbcb@nixpkgs.nixlore.dev>
In-Reply-To: <328426@nixpkgs.nixlore.dev>
References: <328426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328426/commits/1ed5b156bbcb42c77cd0d860d5206a1f1dd589e2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nagstamon/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
index 22350192066e..e76aaf0dee6f 100644
--- a/pkgs/tools/misc/nagstamon/default.nix
+++ b/pkgs/tools/misc/nagstamon/default.nix
@@ -16,9 +16,15 @@ pythonPackages.buildPythonApplication rec {
   dependencies = with pythonPackages; [ configparser pyqt6 psutil requests
      beautifulsoup4 keyring requests-kerberos lxml dbus-python python-dateutil pysocks ];
 
-  runHook preInstall
+  # Enable Workaround for fix this issue : https://github.com/HenriWahl/Nagstamon/issues/1026
+  # On the 3.15 this workaround can be remove.
+  installPhase = ''
+      runHook preInstall
+
       sed -i Nagstamon/QUI/qt.py -e "s/QT_VERSION_STR.split('.')/QT_VERSION_STR.split('.')[0:3]/"
-  '';
+
+      runHook postInstall
+    '';
 
   meta = with lib; {
     description = "Status monitor for the desktop";
