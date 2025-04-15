From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kodiPackages.texturemaker: init at 0.2.10
Date: Tue, 15 Apr 2025 23:33:46 +0000
Message-ID: <399019.patch.03c4f3657c47@nixpkgs.nixlore.dev>
In-Reply-To: <399019@nixpkgs.nixlore.dev>
References: <399019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399019/commits/03c4f3657c47cd364429d01a504c31ce8c24cd55
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kodi/addons/texturemaker/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/texturemaker/default.nix

diff --git a/pkgs/applications/video/kodi/addons/texturemaker/default.nix b/pkgs/applications/video/kodi/addons/texturemaker/default.nix
new file mode 100644
index 000000000000..bbbd3ff04553
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/texturemaker/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildKodiAddon,
+  fetchFromGitHub,
+  jurialmunkey,
+}:
+
+buildKodiAddon rec {
+  pname = "texturemaker";
+  namespace = "script.texturemaker";
+  version = "0.2.10";
+
+  src = fetchFromGitHub {
+    owner = "jurialmunkey";
+    repo = namespace;
+    rev = "v${version}";
+    hash = "sha256-GtUDNc0qatGzgSqQdDJgZnrhI1f+SPyoG9Og+oRFxRM=";
+  };
+
+  propagatedBuildInputs = [
+    jurialmunkey
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/jurialmunkey/script.texturemaker/tree/main";
+    description = "Texture Maker helps skinners build gradient based textures";
+    license = licenses.gpl3Plus;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index 1c9a6950ad75..6873c2af19d5 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -159,6 +159,8 @@ let
 
     osmc-skin = callPackage ../applications/video/kodi/addons/osmc-skin { };
 
+    texturemaker = callPackage ../applications/video/kodi/addons/texturemaker { };
+
     upnext = callPackage ../applications/video/kodi/addons/upnext { };
 
     vfs-libarchive = callPackage ../applications/video/kodi/addons/vfs-libarchive { };
