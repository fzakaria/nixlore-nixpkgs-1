From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] music-player: migrate to by-name
Date: Fri, 06 Sep 2024 03:39:56 +0000
Message-ID: <339972.patch.1d5377fffd39@nixpkgs.nixlore.dev>
In-Reply-To: <339972@nixpkgs.nixlore.dev>
References: <339972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339972/commits/1d5377fffd39a0851fd5ef9de212669a24099d97
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/music-player/default.nix            | 45 -------------------
 pkgs/by-name/mu/music-player/package.nix      | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/audio/music-player/default.nix
 create mode 100644 pkgs/by-name/mu/music-player/package.nix

diff --git a/pkgs/applications/audio/music-player/default.nix b/pkgs/applications/audio/music-player/default.nix
deleted file mode 100644
index 137c46343775..000000000000
--- a/pkgs/applications/audio/music-player/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, alsa-lib
-, darwin
-, fetchFromGitHub
-, pkg-config
-, protobuf
-, rustPlatform
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "music-player";
-  version = "0.2.0-alpha.14";
-
-  src = fetchFromGitHub {
-    owner = "tsirysndr";
-    repo = "music-player";
-    rev = "v${version}";
-    hash = "sha256-l8Y1fc5v0YDm87b+d3DuMgKFiem6WFfJEASplHoqva0=";
-  };
-
-  cargoHash = "sha256-nnOHuAn+eGf+iiX3QbDTH4zHMQ6KV4QP6RnyBhLMrEc=";
-
-  nativeBuildInputs = [
-    protobuf
-    rustPlatform.bindgenHook
-  ] ++ lib.optionals stdenv.isLinux [
-    pkg-config
-  ];
-
-  buildInputs = lib.optionals stdenv.isLinux [
-    alsa-lib
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.AudioUnit
-  ];
-
-  meta = with lib; {
-    description = "Extensible music player daemon written in Rust";
-    homepage = "https://github.com/tsirysndr/music-player";
-    changelog = "https://github.com/tsirysndr/music-player/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = [ ];
-    mainProgram = "music-player";
-  };
-}
diff --git a/pkgs/by-name/mu/music-player/package.nix b/pkgs/by-name/mu/music-player/package.nix
new file mode 100644
index 000000000000..137c46343775
--- /dev/null
+++ b/pkgs/by-name/mu/music-player/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, alsa-lib
+, darwin
+, fetchFromGitHub
+, pkg-config
+, protobuf
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "music-player";
+  version = "0.2.0-alpha.14";
+
+  src = fetchFromGitHub {
+    owner = "tsirysndr";
+    repo = "music-player";
+    rev = "v${version}";
+    hash = "sha256-l8Y1fc5v0YDm87b+d3DuMgKFiem6WFfJEASplHoqva0=";
+  };
+
+  cargoHash = "sha256-nnOHuAn+eGf+iiX3QbDTH4zHMQ6KV4QP6RnyBhLMrEc=";
+
+  nativeBuildInputs = [
+    protobuf
+    rustPlatform.bindgenHook
+  ] ++ lib.optionals stdenv.isLinux [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    alsa-lib
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.AudioUnit
+  ];
+
+  meta = with lib; {
+    description = "Extensible music player daemon written in Rust";
+    homepage = "https://github.com/tsirysndr/music-player";
+    changelog = "https://github.com/tsirysndr/music-player/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = [ ];
+    mainProgram = "music-player";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e69ca4d78f5b..e3d4bc99d2f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32000,8 +32000,6 @@ with pkgs;
 
   musescore = qt6.callPackage ../applications/audio/musescore { };
 
-  music-player = callPackage ../applications/audio/music-player { };
-
   mmh = callPackage ../applications/networking/mailreaders/mmh { };
   mutt = callPackage ../applications/networking/mailreaders/mutt { };
 
