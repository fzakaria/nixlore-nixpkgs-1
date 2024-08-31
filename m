From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! fixup! home-assistant-custom-lovelace-modules.timer-bar-card: init at 1.30.2
Date: Sat, 31 Aug 2024 09:34:50 +0000
Message-ID: <338584.patch.7bf1e554523d@nixpkgs.nixlore.dev>
In-Reply-To: <338584@nixpkgs.nixlore.dev>
References: <338584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338584/commits/7bf1e554523d8e5366db2a1bf3619554d33d3bab
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../timer-bar-card/default.nix                | 39 -------------------
 .../timer-bar-card/package.nix                | 39 +++++++++++++++++++
 2 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
deleted file mode 100644
index 25f3d0cc3675..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-buildNpmPackage rec {
-  pname = "timer-bar-card";
-  version = "1.30.2";
-
-  src = fetchFromGitHub {
-    owner = "rianadon";
-    repo = "timer-bar-card";
-    rev = "v${version}";
-    hash = "sha256-iPfLZ87+vTwP5MAbielbP+1IayN9L0N26yLmggtKeVM=";
-  };
-
-  npmDepsHash = "sha256-nFLWixY6gt6qNarg8u9lpXb6IBN9RJPbGFeOAL5q1Yk=";
-
-  makeCacheWritable = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/timer-bar-card.js $out
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "timer-bar-card.js";
-
-  meta = with lib; {
-    description = "A progress bar display for Home Assistant timers";
-    homepage = "https://github.com/rianadon/timer-bar-card";
-    license = licenses.mit;
-    maintainers = with maintainers; [ matthiasbeyer ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/package.nix
new file mode 100644
index 000000000000..25f3d0cc3675
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+}:
+
+buildNpmPackage rec {
+  pname = "timer-bar-card";
+  version = "1.30.2";
+
+  src = fetchFromGitHub {
+    owner = "rianadon";
+    repo = "timer-bar-card";
+    rev = "v${version}";
+    hash = "sha256-iPfLZ87+vTwP5MAbielbP+1IayN9L0N26yLmggtKeVM=";
+  };
+
+  npmDepsHash = "sha256-nFLWixY6gt6qNarg8u9lpXb6IBN9RJPbGFeOAL5q1Yk=";
+
+  makeCacheWritable = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/timer-bar-card.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "timer-bar-card.js";
+
+  meta = with lib; {
+    description = "A progress bar display for Home Assistant timers";
+    homepage = "https://github.com/rianadon/timer-bar-card";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.all;
+  };
+}
