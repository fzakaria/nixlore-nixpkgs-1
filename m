From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kodiPackages.jurialmunkey: init at 0.2.21
Date: Tue, 15 Apr 2025 23:33:45 +0000
Message-ID: <399019.patch.c912d9b3fca3@nixpkgs.nixlore.dev>
In-Reply-To: <399019@nixpkgs.nixlore.dev>
References: <399019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399019/commits/c912d9b3fca3628dc8d53a89d9e69e3c888a65cf
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kodi/addons/jurialmunkey/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/jurialmunkey/default.nix

diff --git a/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix b/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
new file mode 100644
index 000000000000..ee3e7679fbd2
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/jurialmunkey/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildKodiAddon,
+  fetchFromGitHub,
+  requests,
+  infotagger,
+}:
+
+buildKodiAddon rec {
+  pname = "jurialmunkey";
+  namespace = "script.module.jurialmunkey";
+  version = "0.2.21";
+
+  src = fetchFromGitHub {
+    owner = "jurialmunkey";
+    repo = namespace;
+    rev = "v${version}";
+    hash = "sha256-vcYydVrcVJ7jaeFXCad7pgxvoZy63QLlRS3HO9GsmtU=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    infotagger
+  ];
+
+  passthru = {
+    pythonPath = "resources/modules";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/jurialmunkey/script.module.jurialmunkey/tree/main";
+    description = "Common code required by TMDbHelper and other related jurialmunkey add-ons";
+    license = licenses.gpl3Plus;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index e182c15cef47..1c9a6950ad75 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -215,6 +215,8 @@ let
 
     inputstreamhelper = callPackage ../applications/video/kodi/addons/inputstreamhelper { };
 
+    jurialmunkey = callPackage ../applications/video/kodi/addons/jurialmunkey { };
+
     kodi-six = callPackage ../applications/video/kodi/addons/kodi-six { };
 
     myconnpy = callPackage ../applications/video/kodi/addons/myconnpy { };
