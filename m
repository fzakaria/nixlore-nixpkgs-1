From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qgroundcontrol: Disable bad message
Date: Mon, 09 Dec 2024 05:48:01 +0000
Message-ID: <363467.patch.0f3c997c9bd4@nixpkgs.nixlore.dev>
In-Reply-To: <363467@nixpkgs.nixlore.dev>
References: <363467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363467/commits/0f3c997c9bd44e978dc6f113eb3f299348069555
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 380350455a9e896ae0708afc779663c55d7b1c32)
---
 .../qgroundcontrol/disable-bad-message.patch  | 29 +++++++++++++++++++
 pkgs/by-name/qg/qgroundcontrol/package.nix    |  4 +++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/disable-bad-message.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/disable-bad-message.patch b/pkgs/by-name/qg/qgroundcontrol/disable-bad-message.patch
new file mode 100644
index 000000000000..31ed17c43bc6
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/disable-bad-message.patch
@@ -0,0 +1,29 @@
+diff --git a/src/QGCApplication.cc b/src/QGCApplication.cc
+index 7992ed00d..a9e0f0ba7 100644
+--- a/src/QGCApplication.cc
++++ b/src/QGCApplication.cc
+@@ -207,24 +207,6 @@ QGCApplication::QGCApplication(int &argc, char* argv[], bool unitTesting)
+                     "sudo apt-get remove modemmanager</pre>").arg(qgcApp()->applicationName())));
+             return;
+         }
+-        // Determine if we have the correct permissions to access USB serial devices
+-        QFile permFile("/etc/group");
+-        if(permFile.open(QIODevice::ReadOnly)) {
+-            while(!permFile.atEnd()) {
+-                QString line = permFile.readLine();
+-                if (line.contains("dialout") && !line.contains(getenv("USER"))) {
+-                    permFile.close();
+-                    _exitWithError(QString(
+-                        tr("The current user does not have the correct permissions to access serial devices. "
+-                           "You should also remove modemmanager since it also interferes.<br/><br/>"
+-                           "If you are using Ubuntu, execute the following commands to fix these issues:<br/>"
+-                           "<pre>sudo usermod -a -G dialout $USER<br/>"
+-                           "sudo apt-get remove modemmanager</pre>")));
+-                    return;
+-                }
+-            }
+-            permFile.close();
+-        }
+ 
+         // Always set style to default, this way QT_QUICK_CONTROLS_STYLE environment variable doesn't cause random changes in ui
+         QQuickStyle::setStyle("Default");
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index b27e6bb51b4a..4650b594c5e6 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -91,6 +91,10 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  patches = [
+    ./disable-bad-message.patch
+  ];
+
   meta = {
     description = "Provides full ground station support and configuration for the PX4 and APM Flight Stacks";
     homepage = "https://qgroundcontrol.com/";
