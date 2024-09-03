From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] home-assistant-custom-lovelace-components.horizon-card: init at 1.1.0
Date: Tue, 03 Sep 2024 15:00:53 +0000
Message-ID: <339265.patch.467b9b5549f4@nixpkgs.nixlore.dev>
In-Reply-To: <339265@nixpkgs.nixlore.dev>
References: <339265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339265/commits/467b9b5549f4137be00b37f6b0134dcb158696ff
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../horizon-card/default.nix                  | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/default.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/default.nix
new file mode 100644
index 000000000000..c22ecf4dceb6
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/default.nix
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
