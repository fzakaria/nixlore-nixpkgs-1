From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ffmpeg-livepeer: init at 7.0.1
Date: Fri, 08 Nov 2024 04:29:29 +0000
Message-ID: <354396.patch.1628b4a4e654@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396/commits/1628b4a4e6544a94785f64eaca695a48c26a217c
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffmpeg-livepeer/package.nix | 29 +++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ff/ffmpeg-livepeer/package.nix

diff --git a/pkgs/by-name/ff/ffmpeg-livepeer/package.nix b/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
new file mode 100644
index 000000000000..9cbd88f92ae4
--- /dev/null
+++ b/pkgs/by-name/ff/ffmpeg-livepeer/package.nix
@@ -0,0 +1,29 @@
+{
+  ffmpeg_7-headless,
+  lib,
+  fetchFromGitHub,
+}:
+
+(ffmpeg_7-headless.override {
+  version = "7.0.1-unstable-2024-07-10";
+  withCudaLLVM = true;
+  source = fetchFromGitHub {
+    owner = "livepeer";
+    repo = "FFmpeg";
+    rev = "d9751c73e714b01b363483db358b1ea8022c9bea"; # From branch n*-livepeer
+    hash = "sha256-IJVpb/k+obGFD9uOoIVHCd2ZiGL3CA4CV3D+Q9vMbQM=";
+  };
+}).overrideAttrs
+  (old: {
+    pname = "ffmpeg-livepeer";
+
+    meta = {
+      inherit (old.meta)
+        license
+        mainProgram
+        pkgConfigModules
+        platforms
+        ;
+      maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    };
+  })
