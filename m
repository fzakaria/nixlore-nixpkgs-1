From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] dmlive: move to by-name
Date: Thu, 07 Nov 2024 12:23:46 +0000
Message-ID: <354218.patch.a3bca7ee9f96@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/a3bca7ee9f96e517031f2144eda563869261b624
X-GitHub-Login: yadokani389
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
index 49d21fee39c1..c9cf53dbae24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23967,8 +23967,6 @@ with pkgs;
 
   dmarc-metrics-exporter = callPackage ../servers/monitoring/prometheus/dmarc-metrics-exporter { };
 
-  dmlive = callPackage ../applications/video/dmlive { };
-
   do-agent = callPackage ../servers/monitoring/do-agent { };
 
   dodgy = with python3Packages; toPythonApplication dodgy;
