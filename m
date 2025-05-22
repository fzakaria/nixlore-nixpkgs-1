From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] livekit-ingress: init at 1.4.3
Date: Thu, 22 May 2025 12:58:40 +0000
Message-ID: <409757.patch.258237697456@nixpkgs.nixlore.dev>
In-Reply-To: <409757@nixpkgs.nixlore.dev>
References: <409757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409757/commits/25823769745660be1afca9bb3ba807a0e27b04da
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-ingress/package.nix | 58 +++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/li/livekit-ingress/package.nix

diff --git a/pkgs/by-name/li/livekit-ingress/package.nix b/pkgs/by-name/li/livekit-ingress/package.nix
new file mode 100644
index 000000000000..96c9860a6cc6
--- /dev/null
+++ b/pkgs/by-name/li/livekit-ingress/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  glib,
+  gst_all_1,
+}:
+
+buildGoModule rec {
+  pname = "livekit-ingress";
+  version = "1.4.3";
+
+  src = fetchFromGitHub {
+    owner = "livekit";
+    repo = "ingress";
+    tag = "v${version}";
+    hash = "sha256-gt1oIAKEBwQWqDCLSsRgoe7oIk5jDNReN+dFYUNnRUc=";
+  };
+
+  vendorHash = "sha256-fttI+xNzHiDWKGkl20oGJOcWffElmmqNd7gbb5FiQZc=";
+
+  subPackages = [ "cmd/server" ];
+
+  postInstall = ''
+    mv $out/bin/server $out/bin/ingress
+    wrapProgram $out/bin/ingress --suffix GST_PLUGIN_SYSTEM_PATH_1_0 ":" $GST_PLUGIN_SYSTEM_PATH_1_0
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = with gst_all_1; [
+    glib
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+    gst-libav
+  ];
+
+  # there are no actual tests, and we don't need to spend
+  # another 5 minutes of cgo to figure that out
+  doCheck = false;
+
+  meta = {
+    description = "Ingest streams (RTMP/WHIP) or files (HLS, MP4) to LiveKit WebRTC";
+    changelog = "https://github.com/livekit/ingress/releases/tag/${src.tag}";
+    homepage = "https://github.com/livekit/ingress";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ k900 ];
+    mainProgram = "ingress";
+  };
+}
