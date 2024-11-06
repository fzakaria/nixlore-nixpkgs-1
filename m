From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dmlive: move to by-name
Date: Wed, 06 Nov 2024 12:59:02 +0000
Message-ID: <354013.patch.7f271a2a6816@nixpkgs.nixlore.dev>
In-Reply-To: <354013@nixpkgs.nixlore.dev>
References: <354013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354013/commits/7f271a2a68163fcb13af13662fb50a9d3be3f1a8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/dmlive/default.nix | 41 ----------------------
 pkgs/by-name/dm/dmlive/package.nix         | 41 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 41 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/video/dmlive/default.nix
 create mode 100644 pkgs/by-name/dm/dmlive/package.nix

diff --git a/pkgs/applications/video/dmlive/default.nix b/pkgs/applications/video/dmlive/default.nix
deleted file mode 100644
index bd01e1bcc4d2..000000000000
--- a/pkgs/applications/video/dmlive/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, makeWrapper
-, openssl
-, mpv
-, ffmpeg
-, nodejs
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "dmlive";
-  version = "5.5.4";
-
-  src = fetchFromGitHub {
-    owner = "THMonster";
-    repo = pname;
-    rev = "688ddda12ed70a7ad25ede63e948e1cba143a307"; # no tag
-    hash = "sha256-M7IZ2UzusWovyhigyUXasmSEz4J79gnFyivHVUqfUKg=";
-  };
-
-  cargoHash = "sha256-d3vI2iv2Db1XZQc3uaNfkUpDyNKPvHkb/0zEwRTOWZ0=";
-
-  OPENSSL_NO_VENDOR = true;
-
-  nativeBuildInputs = [ pkg-config makeWrapper ];
-  buildInputs = [ openssl ];
-
-  postInstall = ''
-    wrapProgram "$out/bin/dmlive" --prefix PATH : "${lib.makeBinPath [ mpv ffmpeg nodejs ]}"
-  '';
-
-  meta = with lib; {
-    description = "Tool to play and record videos or live streams with danmaku";
-    homepage = "https://github.com/THMonster/dmlive";
-    license = licenses.mit;
-    mainProgram = "dmlive";
-    maintainers = with maintainers; [ nickcao ];
-  };
-}
diff --git a/pkgs/by-name/dm/dmlive/package.nix b/pkgs/by-name/dm/dmlive/package.nix
new file mode 100644
index 000000000000..bd01e1bcc4d2
--- /dev/null
+++ b/pkgs/by-name/dm/dmlive/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, makeWrapper
+, openssl
+, mpv
+, ffmpeg
+, nodejs
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dmlive";
+  version = "5.5.4";
+
+  src = fetchFromGitHub {
+    owner = "THMonster";
+    repo = pname;
+    rev = "688ddda12ed70a7ad25ede63e948e1cba143a307"; # no tag
+    hash = "sha256-M7IZ2UzusWovyhigyUXasmSEz4J79gnFyivHVUqfUKg=";
+  };
+
+  cargoHash = "sha256-d3vI2iv2Db1XZQc3uaNfkUpDyNKPvHkb/0zEwRTOWZ0=";
+
+  OPENSSL_NO_VENDOR = true;
+
+  nativeBuildInputs = [ pkg-config makeWrapper ];
+  buildInputs = [ openssl ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/dmlive" --prefix PATH : "${lib.makeBinPath [ mpv ffmpeg nodejs ]}"
+  '';
+
+  meta = with lib; {
+    description = "Tool to play and record videos or live streams with danmaku";
+    homepage = "https://github.com/THMonster/dmlive";
+    license = licenses.mit;
+    mainProgram = "dmlive";
+    maintainers = with maintainers; [ nickcao ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d838013ae783..a8a39f1fc0eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23976,8 +23976,6 @@ with pkgs;
 
   dmarc-metrics-exporter = callPackage ../servers/monitoring/prometheus/dmarc-metrics-exporter { };
 
-  dmlive = callPackage ../applications/video/dmlive { };
-
   do-agent = callPackage ../servers/monitoring/do-agent { };
 
   dodgy = with python3Packages; toPythonApplication dodgy;
