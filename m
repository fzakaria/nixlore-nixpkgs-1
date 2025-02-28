From: "DrymarchonShaun" <DrymarchonShaun@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] arma3-unix-launcher: update patch disabling steam integration
Date: Fri, 28 Feb 2025 01:56:00 +0000
Message-ID: <385695.patch.43bf2457a5f3@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/43bf2457a5f33d7aa7de2d5244bf8a71d1e73f82
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this patch was disabling steam integration entirely, updating it to
instead invert the --disable-steam-integration option so that its
disabled by default (there's a bug that stops the game from launching
with steam-integration enabled - see muttleyxd/arma3-unix-launcher#284
for more info)

(cherry picked from commit 9c71511b4e785f51fb4d72345cdae572e7288be7)
---
 .../disable_steam_integration.patch           | 41 ++++++++-----------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ar/arma3-unix-launcher/disable_steam_integration.patch b/pkgs/by-name/ar/arma3-unix-launcher/disable_steam_integration.patch
index 556c384d5e2f..d07244e71526 100644
--- a/pkgs/by-name/ar/arma3-unix-launcher/disable_steam_integration.patch
+++ b/pkgs/by-name/ar/arma3-unix-launcher/disable_steam_integration.patch
@@ -1,25 +1,18 @@
-diff --git a/src/arma3-unix-launcher/mainwindow.cpp b/src/arma3-unix-launcher/mainwindow.cpp
-index 66b73cc..f89f66b 100644
---- a/src/arma3-unix-launcher/mainwindow.cpp
-+++ b/src/arma3-unix-launcher/mainwindow.cpp
-@@ -56,6 +56,3 @@ MainWindow::MainWindow(std::unique_ptr<ARMA3::Client> arma3_client, std::filesys
- {
--    if (use_steam_integration)
--        steam_integration = std::make_unique<Steam::SteamIntegration>(ARMA3::Definitions::app_id);
--    else
--        steam_integration = std::make_unique<Steam::IntegrationStub>(ARMA3::Definitions::app_id);
-+    steam_integration = std::make_unique<Steam::IntegrationStub>(ARMA3::Definitions::app_id);
- 
-diff --git a/src/dayz-linux-launcher/mainwindow.cpp b/src/dayz-linux-launcher/mainwindow.cpp
-index d9223db..5773593 100644
---- a/src/dayz-linux-launcher/mainwindow.cpp
-+++ b/src/dayz-linux-launcher/mainwindow.cpp
-@@ -56,6 +56,3 @@ MainWindow::MainWindow(std::unique_ptr<DayZ::Client> arma3_client, std::filesyst
- {
--    if (use_steam_integration)
--        steam_integration = std::make_unique<Steam::SteamIntegration>(DayZ::Definitions::app_id);
--    else
--        steam_integration = std::make_unique<Steam::IntegrationStub>(DayZ::Definitions::app_id);
-+    steam_integration = std::make_unique<Steam::IntegrationStub>(DayZ::Definitions::app_id);
- 
+diff --git a/src/arma3-unix-launcher/main.cpp b/src/arma3-unix-launcher/main.cpp
+index 10f6ed9..c706734 100644
+--- a/src/arma3-unix-launcher/main.cpp
++++ b/src/arma3-unix-launcher/main.cpp
+@@ -216,3 +216,3 @@ int main(int argc, char *argv[])
 
+-        MainWindow w(std::move(client), config_file, parser.get<bool>("--disable-steam-integration"));
++        MainWindow w(std::move(client), config_file, !parser.get<bool>("--disable-steam-integration"));
+         w.show();
+diff --git a/src/dayz-linux-launcher/main.cpp b/src/dayz-linux-launcher/main.cpp
+index f30bf8a..e0cef66 100644
+--- a/src/dayz-linux-launcher/main.cpp
++++ b/src/dayz-linux-launcher/main.cpp
+@@ -216,3 +216,3 @@ int main(int argc, char *argv[])
+
+-        MainWindow w(std::move(client), config_file, parser.get<bool>("--disable-steam-integration"));
++        MainWindow w(std::move(client), config_file, !parser.get<bool>("--disable-steam-integration"));
+         w.show();
