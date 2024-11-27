From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kodiPackages.twitch: init at 3.0.2
Date: Wed, 27 Nov 2024 16:19:31 +0000
Message-ID: <359610.patch.ba899fbc1a3a@nixpkgs.nixlore.dev>
In-Reply-To: <359610@nixpkgs.nixlore.dev>
References: <359610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359610/commits/ba899fbc1a3a856ce6b569afad085224237c20d2
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/twitch/default.nix      | 38 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/twitch/default.nix

diff --git a/pkgs/applications/video/kodi/addons/twitch/default.nix b/pkgs/applications/video/kodi/addons/twitch/default.nix
new file mode 100644
index 000000000000..57c2a73580d8
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/twitch/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rel,
+  buildKodiAddon,
+  fetchzip,
+  addonUpdateScript,
+  requests,
+  python-twitch,
+}:
+buildKodiAddon rec {
+  pname = "twitch";
+  namespace = "plugin.video.twitch";
+  version = "3.0.1";
+
+  src = fetchzip {
+    url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
+    sha256 = "sha256-EQj4/yejzUVzLfiYHw38ip1DIqfShnEVrxcfLYjbBaI=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    python-twitch
+  ];
+
+  passthru = {
+    pythonPath = "lib";
+    updateScript = addonUpdateScript {
+      attrPath = "kodi.packages.trakt";
+    };
+  };
+
+  meta = {
+    homepage = "https://kodi.wiki/view/Add-on:Twitch";
+    description = "Twitch.tv livestream integration";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ itepastra ];
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index fd7463b494f4..9f4b64b07b07 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -213,6 +213,8 @@ let
 
     typing_extensions = callPackage ../applications/video/kodi/addons/typing_extensions { };
 
+    twitch = callPackage ../applications/video/kodi/addons/twitch { };
+
     arrow = callPackage ../applications/video/kodi/addons/arrow { };
 
     trakt-module = callPackage ../applications/video/kodi/addons/trakt-module { };
