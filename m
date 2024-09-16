From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openboard: disable software updates by default
Date: Mon, 16 Sep 2024 16:37:28 +0000
Message-ID: <342346.patch.7e45c9e19035@nixpkgs.nixlore.dev>
In-Reply-To: <342346@nixpkgs.nixlore.dev>
References: <342346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342346/commits/7e45c9e19035e8459b9c961ce5a48300b858925b
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing with Nix means updating won’t work this way anyway, and
disabling also hopefully means reduced telemetry. This also hides
the action to manually check from the dropdown menu.
---
 pkgs/applications/graphics/openboard/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
index 4c7ad13946c9..9bf830a2302a 100644
--- a/pkgs/applications/graphics/openboard/default.nix
+++ b/pkgs/applications/graphics/openboard/default.nix
@@ -55,6 +55,11 @@ in stdenv.mkDerivation (finalAttrs: {
       --replace-fail '/usr/include/quazip5' '${lib.getDev quazip}/include/QuaZip-Qt5-${quazip.version}/quazip' \
       --replace-fail '-lquazip5' '-lquazip1-qt5' \
       --replace-fail '/usr/include/poppler' '${lib.getDev poppler}/include/poppler'
+
+    substituteInPlace resources/etc/OpenBoard.config \
+      --replace-fail 'EnableAutomaticSoftwareUpdates=true' 'EnableAutomaticSoftwareUpdates=false' \
+      --replace-fail 'EnableSoftwareUpdates=true' 'EnableAutomaticSoftwareUpdates=false' \
+      --replace-fail 'HideCheckForSoftwareUpdate=false' 'HideCheckForSoftwareUpdate=true'
   '';
 
   nativeBuildInputs = [ qmake copyDesktopItems wrapQtAppsHook ];
