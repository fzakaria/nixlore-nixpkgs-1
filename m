From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cool-retro-term: fix Qt runtime dependency
Date: Fri, 14 Feb 2025 06:07:12 +0000
Message-ID: <381962.patch.662c7f1dd52c@nixpkgs.nixlore.dev>
In-Reply-To: <381962@nixpkgs.nixlore.dev>
References: <381962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381962/commits/662c7f1dd52c9104b457dd659d30e99626594791
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously failed with `module "QtQuick.Dialogs" is not installed`.
QtQuick.Dialogs is not included in qtquickcontrols2, but rather
qtquickcontrols.
---
 .../applications/terminal-emulators/cool-retro-term/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
index 5386ae950e34..9af3032faf32 100644
--- a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
+++ b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
@@ -5,6 +5,7 @@
   mkDerivation,
   qtbase,
   qmltermwidget,
+  qtquickcontrols,
   qtquickcontrols2,
   qtgraphicaleffects,
   qmake,
@@ -29,6 +30,7 @@ mkDerivation rec {
   buildInputs = [
     qtbase
     qmltermwidget
+    qtquickcontrols
     qtquickcontrols2
     qtgraphicaleffects
   ];
