From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.sankey-chart: init at 3.5.0
Date: Thu, 31 Oct 2024 15:15:22 +0000
Message-ID: <352636.patch.87c65ebb763c@nixpkgs.nixlore.dev>
In-Reply-To: <352636@nixpkgs.nixlore.dev>
References: <352636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352636/commits/87c65ebb763c8738e4499f2aa44a524cbede45a6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/default.nix       |  2 +
 .../sankey-chart/default.nix                  | 37 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/default.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
index 6271c3681bb1..80c92cded6b3 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
@@ -31,6 +31,8 @@
 
   rmv-card = callPackage ./rmv-card { };
 
+  sankey-chart = callPackage ./sankey-chart { };
+
   template-entity-row = callPackage ./template-entity-row { };
 
   universal-remote-card = callPackage ./universal-remote-card { };
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/default.nix
new file mode 100644
index 000000000000..d9b1c25b1cc5
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "sankey-chart";
+  version = "3.5.0";
+
+  src = fetchFromGitHub {
+    owner = "MindFreeze";
+    repo = "ha-sankey-chart";
+    rev = "v${version}";
+    hash = "sha256-cQZPWyXMwJZAhsWYtNLGXpelvmeWlyQbaoqYREwfeNg=";
+  };
+
+  npmDepsHash = "sha256-GXhxMq0h/AmLGIiq2N/hSi+4O9uNDPawaSdPmJ8OyX8=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out/
+    cp -v dist/ha-sankey-chart.js $out/sankey-chart.js
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Home Assistant lovelace card to display a sankey chart.";
+    homepage = "https://github.com/MindFreeze/ha-sankey-chart";
+    changelog = "https://github.com/MindFreeze/ha-sankey-chart/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+    platforms = lib.platforms.all;
+  };
+}
