From: "Dominic Delabruere" <ddelabru@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ersatz-jjy: init at 0.5
Date: Tue, 25 Feb 2025 22:46:49 +0000
Message-ID: <385114.patch.9cdce5e86ee7@nixpkgs.nixlore.dev>
In-Reply-To: <385114@nixpkgs.nixlore.dev>
References: <385114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385114/commits/9cdce5e86ee73fed1372b443686428f7139712e6
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ersatz-jjy is a CLI application to simulate the JJY longwave radio
time signal used in Japan, by exploiting third-harmonic
electromagnetic radiation from analog audio outputs (speakers and
headphone drivers). It also includes ersatz-wwvb, which does the
same for the WWVB longwave time signal used in North America.
---
 pkgs/by-name/er/ersatz-jjy/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/er/ersatz-jjy/package.nix

diff --git a/pkgs/by-name/er/ersatz-jjy/package.nix b/pkgs/by-name/er/ersatz-jjy/package.nix
new file mode 100644
index 000000000000..23a0156979de
--- /dev/null
+++ b/pkgs/by-name/er/ersatz-jjy/package.nix
@@ -0,0 +1,40 @@
+{
+  alsa-lib,
+  cmake,
+  fetchFromGitHub,
+  lib,
+  libjack2,
+  pkg-config,
+  portaudio,
+  stdenv,
+}:
+stdenv.mkDerivation rec {
+  pname = "ersatz-jjy";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "ddelabru";
+    repo = "ersatz-jjy";
+    tag = "v${version}";
+    hash = "sha256-Yb5o9tqAiLcU6bgXG/WBD5DHUj8yi9Wi1kfCZ6GEIdM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libjack2
+    portaudio
+  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform alsa-lib) [ alsa-lib ];
+
+  meta = {
+    description = "JJY time code simulator";
+    license = lib.licenses.gpl3Plus;
+    homepage = "https://github.com/ddelabru/ersatz-jjy";
+    maintainers = with lib.maintainers; [ ddelabru ];
+    mainProgram = "ersatz-jjy";
+    platforms = lib.platforms.unix;
+  };
+}
