From: "purrpurrn" <scrcpynovideoaudiocodecraw+hdmzwl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpv-subtitle-lines: init at 0-unstable-2024-05-19
Date: Wed, 14 Aug 2024 18:57:15 +0000
Message-ID: <334694.patch.ed15cbbff9b2@nixpkgs.nixlore.dev>
In-Reply-To: <334694@nixpkgs.nixlore.dev>
References: <334694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334694/commits/ed15cbbff9b20fb49636c8598ea80ae28cd01b56
X-GitHub-Login: purrpurrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/default.nix             |  1 +
 .../video/mpv/scripts/mpv-subtitle-lines.nix  | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix

diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
index 4947bf7a4dd1..85d3c776f788 100644
--- a/pkgs/applications/video/mpv/scripts/default.nix
+++ b/pkgs/applications/video/mpv/scripts/default.nix
@@ -117,6 +117,7 @@ let
       mpv-osc-tethys = callPackage ./mpv-osc-tethys.nix { };
       mpv-playlistmanager = callPackage ./mpv-playlistmanager.nix { };
       mpv-slicing = callPackage ./mpv-slicing.nix { };
+      mpv-subtitle-lines = callPackage ./mpv-subtitle-lines.nix { };
       mpv-webm = callPackage ./mpv-webm.nix { };
       mpvacious = callPackage ./mpvacious.nix { };
       quack = callPackage ./quack.nix { };
diff --git a/pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix b/pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix
new file mode 100644
index 000000000000..2e73d31c2bc0
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix
@@ -0,0 +1,27 @@
+{
+  fetchFromGitHub,
+  buildLua,
+  lib,
+  unstableGitUpdater,
+}:
+
+buildLua {
+  pname = "mpv-subtitle-lines";
+  version = "0-unstable-2024-05-19";
+
+  src = fetchFromGitHub {
+    owner = "christoph-heinrich";
+    repo = "mpv-subtitle-lines";
+    rev = "f0a85c7ba3370b490c46a77dcb2e212c0b149a50";
+    hash = "sha256-m9LHIz/hAOEq0DzHY3Jd1LM1cfxZng6Iaqrug1PfnAE=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "List and search subtitle lines of the selected subtitle track";
+    homepage = "https://github.com/christoph-heinrich/mpv-subtitle-lines";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ purrpurrn ];
+  };
+}
