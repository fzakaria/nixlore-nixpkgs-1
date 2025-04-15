From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kodiPackages.robotocjksc: init at 0.0.3
Date: Tue, 15 Apr 2025 23:33:44 +0000
Message-ID: <399019.patch.09e6a49dd59e@nixpkgs.nixlore.dev>
In-Reply-To: <399019@nixpkgs.nixlore.dev>
References: <399019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399019/commits/09e6a49dd59eba64652d069324808f423b9db0e5
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi/addons/robotocjksc/default.nix | 25 +++++++++++++++++++
 pkgs/top-level/kodi-packages.nix              |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/video/kodi/addons/robotocjksc/default.nix

diff --git a/pkgs/applications/video/kodi/addons/robotocjksc/default.nix b/pkgs/applications/video/kodi/addons/robotocjksc/default.nix
new file mode 100644
index 000000000000..5ed3fa6345bf
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/robotocjksc/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildKodiAddon,
+  fetchFromGitHub,
+}:
+
+buildKodiAddon rec {
+  pname = "robotocjksc";
+  namespace = "resource.font.robotocjksc";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "jurialmunkey";
+    repo = namespace;
+    rev = "v${version}";
+    hash = "sha256-s/h/KKlGYGMvf7RdI9ONk4S+NCzlaDX5w3CdNfbC2KE=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/jurialmunkey/resource.font.robotocjksc";
+    description = "Roboto CJKSC fonts";
+    license = licenses.asl20;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index 0a3b2d864bd0..e182c15cef47 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -133,6 +133,8 @@ let
 
     raiplay = callPackage ../applications/video/kodi/addons/raiplay { };
 
+    robotocjksc = callPackage ../applications/video/kodi/addons/robotocjksc { };
+
     skyvideoitalia = callPackage ../applications/video/kodi/addons/skyvideoitalia { };
 
     svtplay = callPackage ../applications/video/kodi/addons/svtplay { };
