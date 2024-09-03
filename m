From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! home-assistant-custom-lovelace-components.horizon-card: init at 1.1.0
Date: Tue, 03 Sep 2024 15:00:54 +0000
Message-ID: <339265.patch.af594d40ae38@nixpkgs.nixlore.dev>
In-Reply-To: <339265@nixpkgs.nixlore.dev>
References: <339265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339265/commits/af594d40ae38cadc37045de6ad8ccec3826fbbd1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../horizon-card/default.nix                  | 50 -------------------
 .../horizon-card/package.nix                  | 50 +++++++++++++++++++
 2 files changed, 50 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/default.nix
deleted file mode 100644
index c22ecf4dceb6..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  mkYarnPackage,
-  fetchYarnDeps,
-  fetchFromGitHub,
-}:
-
-mkYarnPackage rec {
-  pname = "horizon-card";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "rejuvenate";
-    repo = "lovelace-horizon-card";
-    rev = "v${version}";
-    hash = "sha256-GJzclfyk/HsT5NVRh6T1mUpEAVKWjovH71ZY2JoBUig=";
-  };
-
-  # packageJSON = src + "/package.json";
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
-    hash = "sha256-111sRR9zA9D22xBdh4XfLueGVA2ERXmGEp54x0OFDFY=";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn --offline build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/horizon-card.js $out
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Sun Card successor: Visualize the position of the Sun over the horizon";
-    homepage = "https://github.com/rejuvenate/lovelace-horizon-card";
-    license = licenses.mit;
-    maintainers = with maintainers; [ matthiasbeyer ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
new file mode 100644
index 000000000000..c22ecf4dceb6
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  mkYarnPackage,
+  fetchYarnDeps,
+  fetchFromGitHub,
+}:
+
+mkYarnPackage rec {
+  pname = "horizon-card";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "rejuvenate";
+    repo = "lovelace-horizon-card";
+    rev = "v${version}";
+    hash = "sha256-GJzclfyk/HsT5NVRh6T1mUpEAVKWjovH71ZY2JoBUig=";
+  };
+
+  # packageJSON = src + "/package.json";
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-111sRR9zA9D22xBdh4XfLueGVA2ERXmGEp54x0OFDFY=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/horizon-card.js $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Sun Card successor: Visualize the position of the Sun over the horizon";
+    homepage = "https://github.com/rejuvenate/lovelace-horizon-card";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.all;
+  };
+}
