From: "Igor Rzegocki" <igor@rzegocki.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput-three-finger-drag: init at 0.1
Date: Fri, 06 Dec 2024 20:33:47 +0000
Message-ID: <362559.patch.12e542063d69@nixpkgs.nixlore.dev>
In-Reply-To: <362559@nixpkgs.nixlore.dev>
References: <362559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362559/commits/12e542063d69a17e85530a3a4daf385c2d44aaf1
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 .../li/libinput-three-finger-drag/package.nix | 38 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/libinput-three-finger-drag/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 3f67d05d9289..525fcd084669 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -28,6 +28,8 @@
 
 - [agorakit](https://github.com/agorakit/agorakit), an organization tool for citizens' collectives. Available with [services.agorakit](options.html#opt-services.agorakit.enable).
 
+- [libinput-three-finger-drag](https://github.com/marsqing/libinput-three-finger-drag), three-finger-drag support for libinput.
+
 - [mqtt-exporter](https://github.com/kpetremann/mqtt-exporter/), a Prometheus exporter for exposing messages from MQTT. Available as [services.prometheus.exporters.mqtt](#opt-services.prometheus.exporters.mqtt.enable).
 
 - [Buffyboard](https://gitlab.postmarketos.org/postmarketOS/buffybox/-/tree/master/buffyboard), a framebuffer on-screen keyboard. Available as [services.buffyboard](option.html#opt-services.buffyboard).
diff --git a/pkgs/by-name/li/libinput-three-finger-drag/package.nix b/pkgs/by-name/li/libinput-three-finger-drag/package.nix
new file mode 100644
index 000000000000..f54099183f0c
--- /dev/null
+++ b/pkgs/by-name/li/libinput-three-finger-drag/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  libinput,
+  xdotool,
+  makeWrapper,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "libinput-three-finger-drag";
+  version = "0.1-unstable-2024-06-17";
+
+  src = fetchFromGitHub {
+    owner = "marsqing";
+    repo = "libinput-three-finger-drag";
+    rev = "6acd3f84b551b855b5f21b08db55e95dae3305c5";
+    hash = "sha256-xmcTb+23d6mMzIfMVjzN6bwV0fWH4p6YhXXqrFmt4TM=";
+  };
+  cargoHash = "sha256-D8a+kaINXqYkNmh1NJWom1p9/ziEzUoJvcknJPZxOS4=";
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ xdotool ];
+
+  postFixup = ''
+    wrapProgram "$out/bin/libinput-three-finger-drag" \
+      --prefix PATH : "${lib.makeBinPath [ libinput ]}"
+  '';
+
+  meta = {
+    description = "Three-finger-drag support for libinput.";
+    homepage = "https://github.com/marsqing/libinput-three-finger-drag";
+    license = with lib.licenses; [ mit ];
+    mainProgram = "libinput-three-finger-drag";
+    maintainers = with lib.maintainers; [ ajgon ];
+    platforms = lib.platforms.linux;
+  };
+}
