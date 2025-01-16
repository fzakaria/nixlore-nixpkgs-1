From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.skipsilence: init at 0-unstable-2024-05-06
Date: Thu, 16 Jan 2025 06:39:29 +0000
Message-ID: <374234.patch.e0f3c630ceba@nixpkgs.nixlore.dev>
In-Reply-To: <374234@nixpkgs.nixlore.dev>
References: <374234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374234/commits/e0f3c630ceba6b450413599b7e2f0fdab8ad54fe
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/skipsilence.nix         | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/skipsilence.nix

diff --git a/pkgs/applications/video/mpv/scripts/skipsilence.nix b/pkgs/applications/video/mpv/scripts/skipsilence.nix
new file mode 100644
index 000000000000..1a6491d3d2f4
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/skipsilence.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+}:
+
+buildLua {
+  pname = "mpv-skipsilence";
+  version = "0-unstable-2024-05-06";
+
+  src = fetchFromGitHub {
+    owner = "ferreum";
+    repo = "mpv-skipsilence";
+    rev = "5ae7c3b6f927e728c22fc13007265682d1ecf98c";
+    hash = "sha256-fg8vfeb68nr0bTBIvr0FnRnoB48/kV957pn22tWcz1g=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Increase playback speed during silence";
+    homepage = "https://github.com/ferreum/mpv-skipsilence";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ mksafavi ];
+  };
+}
