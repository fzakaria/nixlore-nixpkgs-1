From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keysmith: fix empty gui
Date: Sun, 08 Sep 2024 21:55:48 +0000
Message-ID: <340607.patch.1fd89a5e8f82@nixpkgs.nixlore.dev>
In-Reply-To: <340607@nixpkgs.nixlore.dev>
References: <340607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340607/commits/1fd89a5e8f82c5f6bcc21a93448c9778de9c7beb
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Withouth kirigami-addons it displays an empty window and prints:

org/kde/kirigami.2/PageRow.qml:914: Error:
Error while loading page: qrc:/UnlockAccounts.qml:12
module "org.kde.kirigamiaddons.labs.mobileform" is not installed
---
 pkgs/applications/kde/keysmith.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/keysmith.nix b/pkgs/applications/kde/keysmith.nix
index 6dd8e3505b53..08327151b580 100644
--- a/pkgs/applications/kde/keysmith.nix
+++ b/pkgs/applications/kde/keysmith.nix
@@ -7,6 +7,7 @@
 , kdbusaddons
 , ki18n
 , kirigami2
+, kirigami-addons
 , kwindowsystem
 , libsodium
 , qtquickcontrols2
@@ -24,6 +25,7 @@ mkDerivation rec {
     kdbusaddons
     ki18n
     kirigami2
+    kirigami-addons
     kwindowsystem
     libsodium
     qtquickcontrols2
