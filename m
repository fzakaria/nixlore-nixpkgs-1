From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.plotly-graph-card: init at 2.34.0
Date: Thu, 12 Dec 2024 15:37:59 +0000
Message-ID: <364629.patch.e9bf28edaaec@nixpkgs.nixlore.dev>
In-Reply-To: <364629@nixpkgs.nixlore.dev>
References: <364629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364629/commits/e9bf28edaaec7d7a7ad417cfabeb847f9afc3f6a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Highly customisable Lovelace card to plot interactive graphs. Brings
scrolling, zooming, and much more!
---
 .../plotly-chart-card/package.nix             | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix
new file mode 100644
index 000000000000..d868f674497c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildNpmPackage,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+let
+  # The node build requires its pinned esbuild version
+  esbuild = buildGoModule rec {
+    pname = "esbuild";
+    version = "0.16.10";
+
+    src = fetchFromGitHub {
+      owner = "evanw";
+      repo = "esbuild";
+      tag = "v${version}";
+      hash = "sha256-plcI3p/m1tPODZNcBoP/kc3avO11oXww7NIA9wdX+Pc=";
+    };
+
+    vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+
+    meta.mainProgram = "esbuild";
+  };
+in
+
+buildNpmPackage rec {
+  pname = "plotly-graph-card";
+  version = "3.3.5";
+
+  src = fetchFromGitHub {
+    owner = "dbuezas";
+    repo = "lovelace-plotly-graph-card";
+    tag = "v${version}";
+    hash = "sha256-I0lP0Z0tUiuJ4cC2Ud4uePS8zEZIBNP5X3EEa9ZVQ24=";
+  };
+
+  npmDepsHash = "sha256-CwIx5/kAAY+PAjEkJi7/7NpApzFSoIfuIl7zmsaqicE=";
+
+  # for ml-regression-logarithmic
+  forceGitDeps = true;
+  makeCacheWritable = true;
+
+  # custom pinned esbuild version
+  env.ESBUILD_BINARY_PATH = lib.getExe esbuild;
+
+  installPhase = ''
+    install -d $out
+    install -m0644 dist/plotly-graph-card.js $out/
+  '';
+
+  meta = {
+    description = "Highly customisable Lovelace card to plot interactive graphs. Brings scrolling, zooming, and much more";
+    homepage = "https://github.com/dbuezas/lovelace-plotly-graph-card";
+    changelog = "https://github.com/dbuezas/lovelace-plotly-graph-card/releases/tag/${src.tag}";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ hexa ];
+    platforms = lib.platforms.all;
+  };
+}
