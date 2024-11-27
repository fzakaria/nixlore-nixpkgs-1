From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kodiPackages.python-twitch: init at 3.0.2
Date: Wed, 27 Nov 2024 16:19:30 +0000
Message-ID: <359610.patch.68df486a4185@nixpkgs.nixlore.dev>
In-Reply-To: <359610@nixpkgs.nixlore.dev>
References: <359610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359610/commits/68df486a4185943dfd9a846e228da8f9a9f32cf9
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kodi/addons/python-twitch/default.nix     | 38 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/python-twitch/default.nix

diff --git a/pkgs/applications/video/kodi/addons/python-twitch/default.nix b/pkgs/applications/video/kodi/addons/python-twitch/default.nix
new file mode 100644
index 000000000000..5e19e4ab6d29
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/python-twitch/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rel,
+  buildKodiAddon,
+  fetchzip,
+  addonUpdateScript,
+  requests,
+  six,
+}:
+buildKodiAddon rec {
+  pname = "python-twitch";
+  namespace = "script.module.python.twitch";
+  version = "3.0.2";
+
+  src = fetchzip {
+    url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
+    sha256 = "sha256-9MzGrBlMz8nZKTgCJrMAWDxKiZuzlhnTOxbja+XTxCI=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    six
+  ];
+
+  passthru = {
+    pythonPath = "lib";
+    updateScript = addonUpdateScript {
+      attrPath = "kodi.packages.twitch-module";
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/anxdpanic/script.module.python.twitch";
+    description = "Python twitch library packed for Kodi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ itepastra ];
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index d82b6d150a8b..fd7463b494f4 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -185,6 +185,8 @@ let
 
     plugin-cache = callPackage ../applications/video/kodi/addons/plugin-cache { };
 
+    python-twitch = callPackage ../applications/video/kodi/addons/python-twitch { };
+
     requests = callPackage ../applications/video/kodi/addons/requests { };
 
     requests-cache = callPackage ../applications/video/kodi/addons/requests-cache { };
