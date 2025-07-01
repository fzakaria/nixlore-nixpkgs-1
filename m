From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.bdanmaku: init at 0-unstable-2025-01-15
Date: Tue, 01 Jul 2025 23:06:23 +0000
Message-ID: <421630.patch.594e7f3f4d91@nixpkgs.nixlore.dev>
In-Reply-To: <421630@nixpkgs.nixlore.dev>
References: <421630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421630/commits/594e7f3f4d91c31f99453a1cc2414eeec228a246
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/bdanmaku.nix            | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/bdanmaku.nix

diff --git a/pkgs/applications/video/mpv/scripts/bdanmaku.nix b/pkgs/applications/video/mpv/scripts/bdanmaku.nix
new file mode 100644
index 000000000000..05d8924e5e74
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/bdanmaku.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  nix-update-script,
+  biliass,
+}:
+
+buildLua {
+  pname = "bdanmaku";
+  version = "0-unstable-2025-01-15";
+
+  scriptPath = "bdanmaku.lua";
+  src = fetchFromGitHub {
+    owner = "UlyssesZh";
+    repo = "bdanmaku";
+    rev = "c9f2dca413a7148a662f006b8c524ccbd7a1945b";
+    hash = "sha256-XbkKXZoC+Rqn0gSyyw8sn2VJO73MlatOS0lm2tcwcfY=";
+  };
+
+  passthru.extraWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ biliass ])
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Mpv plugin to correctly display Bilibili danmaku, powered by biliass";
+    homepage = "https://github.com/UlyssesZh/bdanmaku";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+  };
+}
