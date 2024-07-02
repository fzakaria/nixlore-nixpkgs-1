From: "Andrea Ghensi" <andrea.ghensi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi-horus: init at 1.1.9
Date: Tue, 02 Jul 2024 21:25:54 +0000
Message-ID: <324154.patch.9e280bc0f3ec@nixpkgs.nixlore.dev>
In-Reply-To: <324154@nixpkgs.nixlore.dev>
References: <324154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324154/commits/9e280bc0f3ece8b533c2d6da400fd96f6cbc8e3f
X-GitHub-Login: sanzoghenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/horus/default.nix       | 20 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/horus/default.nix

diff --git a/pkgs/applications/video/kodi/addons/horus/default.nix b/pkgs/applications/video/kodi/addons/horus/default.nix
new file mode 100644
index 000000000000..c911cd13705d
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/horus/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildKodiAddon, fetchzip, kodi-six }:
+
+buildKodiAddon rec {
+  pname = "horus";
+  namespace = "script.module.horus";
+  version = "1.1.9";
+  src = fetchzip {
+    url = "https://github.com/gtkingbuild/Repo-GTKing/raw/master/omega/zips/${namespace}/${namespace}-${version}.zip";
+    hash = "sha256-kbOFChJ0pNT5glz31qyhVofJUwiuXwy9pnevgQer32Q=";
+  };
+
+  propagatedBuildInputs = [ kodi-six ];
+
+  meta = with lib; {
+    homepage = "https://github.com/gtkingbuild/Repo-GTKing";
+    description = "Horus lets you play Acestream links on Kodi";
+    license = licenses.mit;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index d82b6d150a8b..a9a142e9d951 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -63,6 +63,8 @@ let
 
     formula1 = callPackage ../applications/video/kodi/addons/formula1 { };
 
+    horus = callPackage ../applications/video/kodi/addons/horus { };
+
     iagl = callPackage ../applications/video/kodi/addons/iagl { };
 
     invidious = callPackage ../applications/video/kodi/addons/invidious { };
